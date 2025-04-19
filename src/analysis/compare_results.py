# analyze_comparison_results_v2.py

import json
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
import numpy as np
import argparse
import os
import re

# Define plotting style
sns.set_theme(style="whitegrid")

def load_data(json_path):
    """Loads the comparison results from a JSON file."""
    try:
        with open(json_path, 'r') as f:
            data = json.load(f)
        print(f"Successfully loaded data from {json_path}")
        return data
    except FileNotFoundError:
        print(f"Error: JSON file not found at {json_path}")
        return None
    except json.JSONDecodeError:
        print(f"Error: Could not decode JSON from {json_path}")
        return None
    except Exception as e:
        print(f"An unexpected error occurred while loading data: {e}")
        return None

def extract_model_name(filename):
    """Extracts a cleaner model name from the filename."""
    # Remove prefix if exists
    if filename.startswith("deanonymized-"):
         filename = filename[len("deanonymized-"):]
    # Remove suffix
    if filename.endswith("-v1.pddl"):
        filename = filename[:-len("-v1.pddl")]
    elif filename.endswith(".pddl"):
         filename = filename[:-len(".pddl")]
    # Replace common separators for better readability if needed
    # filename = filename.replace('-', ' ').title()
    return filename

def process_data(data):
    """Processes the raw JSON data into a pandas DataFrame."""
    records = []
    for problem, models in data.items():
        for model_file, actions in models.items():
            is_deanonymized = model_file.startswith("deanonymized-")
            base_model_name = extract_model_name(model_file) # Get consistent model name

            if "error" in actions:
                # Record error, maybe with NaN score or skip
                # For simplicity, we'll skip errors for aggregation plots
                print(f"Skipping errored entry: {problem} - {model_file}")
                continue

            if not actions: # Handle cases where no common actions were found
                 print(f"Skipping empty entry (no common actions): {problem} - {model_file}")
                 continue


            action_similarities = []
            for action_key, details in actions.items():
                 # Basic check if it looks like an action entry
                 if isinstance(details, dict) and "similarity_percentage" in details:
                      records.append({
                          "Problem": problem,
                          "ModelFile": model_file,
                          "Model": base_model_name, # Use extracted name
                          "IsDeanonymized": is_deanonymized,
                          "ActionPair": action_key,
                          "Similarity": details["similarity_percentage"],
                          "ParamScore": details["component_scores"]["parameters"],
                          "PrecondScore": details["component_scores"]["preconditions"],
                          "EffectScore": details["component_scores"]["effects"],
                      })
                      action_similarities.append(details["similarity_percentage"])


            if not action_similarities:
                 print(f"No valid action similarities found for {problem} - {model_file}")

    if not records:
         print("No valid comparison records found in the data.")
         return None

    df = pd.DataFrame(records)
    # Ensure Similarity is numeric, coercing errors (though should be float already)
    df['Similarity'] = pd.to_numeric(df['Similarity'], errors='coerce')
    df.dropna(subset=['Similarity'], inplace=True) # Remove rows where similarity couldn't be parsed

    print(f"Processed {len(df)} valid action comparison records.")
    return df

def plot_average_similarity_all_models(df, output_dir):
    """Plots the average similarity score across all problems for each model."""
    if df is None or df.empty:
        print("Skipping plot: No data available for average similarity per model.")
        return

    # Calculate average similarity per model (using the cleaned name)
    # Group by the consistent 'Model' name, average the 'Similarity'
    avg_scores = df.groupby('Model')['Similarity'].mean().reset_index()
    avg_scores = avg_scores.sort_values('Similarity', ascending=False)

    if avg_scores.empty:
         print("Skipping plot: No data after grouping for average similarity per model.")
         return

    plt.figure(figsize=(12, 7))
    barplot = sns.barplot(x='Similarity', y='Model', data=avg_scores, palette="viridis", hue='Model', dodge=False, legend=False)
    plt.title('Average Action Similarity Score per Model (All Problems)')
    plt.xlabel('Average Similarity Percentage (%)')
    plt.ylabel('Model')
    plt.xlim(0, 100)
    barplot.bar_label(barplot.containers[0], fmt='%.1f%%') # Add labels

    filename = os.path.join(output_dir, "1_avg_similarity_per_model.png")
    plt.tight_layout()
    plt.savefig(filename)
    print(f"Saved: {filename}")
    plt.close()

def plot_similarity_by_problem_model(df, output_dir):
    """Plots similarity scores grouped by problem and model."""
    if df is None or df.empty:
        print("Skipping plot: No data available for similarity by problem/model.")
        return

    # Calculate average similarity per model *per problem*
    avg_scores = df.groupby(['Problem', 'Model'])['Similarity'].mean().reset_index()

    if avg_scores.empty:
         print("Skipping plot: No data after grouping for similarity by problem/model.")
         return

    num_problems = df['Problem'].nunique()
    num_models = df['Model'].nunique()

    # Adjust figure size based on number of problems/models
    fig_width = max(10, num_problems * 2.5)
    fig_height = max(6, num_models * 0.5) if num_models > 5 else 7

    plt.figure(figsize=(fig_width, fig_height))

    # Use Problem on x-axis, Similarity on y, hue for Model
    barplot = sns.barplot(x='Problem', y='Similarity', hue='Model', data=avg_scores, palette='muted')

    plt.title('Average Action Similarity Score by Problem and Model')
    plt.xlabel('Problem Domain')
    plt.ylabel('Average Similarity Percentage (%)')
    plt.ylim(0, 100)
    plt.xticks(rotation=45, ha='right') # Rotate labels if many problems

    # Adjust legend position
    plt.legend(title='Model', bbox_to_anchor=(1.02, 1), loc='upper left')

    filename = os.path.join(output_dir, "2_similarity_by_problem_model.png")
    plt.tight_layout(rect=[0, 0, 0.9, 1]) # Adjust layout to prevent legend cutoff
    plt.savefig(filename)
    print(f"Saved: {filename}")
    plt.close()


def plot_deanonymized_vs_open(df, output_dir):
    """Plots a comparison between deanonymized and open versions."""
    if df is None or df.empty:
        print("Skipping plot: No data available for deanonymized comparison.")
        return

    # Filter for models where both versions might exist
    deanonymized = df[df['IsDeanonymized']].copy()
    open_version = df[~df['IsDeanonymized']].copy()

    # Calculate average similarity per model file per problem first
    avg_deanonymized = deanonymized.groupby(['Problem', 'Model'])['Similarity'].mean().reset_index()
    avg_open = open_version.groupby(['Problem', 'Model'])['Similarity'].mean().reset_index()

    # Merge the two based on Problem and the base Model name
    comparison_df = pd.merge(
        avg_deanonymized,
        avg_open,
        on=['Problem', 'Model'],
        suffixes=('_deanonymized', '_open'),
        how='inner' # Only include pairs where both exist
    )

    if comparison_df.empty:
        print("Skipping plot: No matching deanonymized/open pairs found after grouping.")
        return

    # Plotting - Paired Bar Chart Approach
    plot_df = comparison_df.melt(id_vars=['Problem', 'Model'],
                                 value_vars=['Similarity_deanonymized', 'Similarity_open'],
                                 var_name='VersionType', value_name='AverageSimilarity')

    # --- CORRECTED LINE ---
    # Apply .str.title() correctly after replacements
    plot_df['VersionType'] = plot_df['VersionType'].str.replace('Similarity_', '').str.replace('_', ' ').str.title()
    # --- END CORRECTION ---

    num_pairs = len(comparison_df)
    plt.figure(figsize=(max(10, num_pairs * 1.5), 7))

    barplot = sns.barplot(x='Problem', y='AverageSimilarity', hue='VersionType', data=plot_df, palette='Paired')

    plt.title('Comparison of Average Similarity: Deanonymized vs. Open Versions')
    plt.xlabel('Problem Domain (Model implicitly paired)')
    plt.ylabel('Average Similarity Percentage (%)')
    plt.ylim(0, 100)
    plt.xticks(rotation=45, ha='right')

    plt.legend(title='Version')
    filename = os.path.join(output_dir, "3_deanonymized_vs_open_comparison.png")
    plt.tight_layout()
    plt.savefig(filename)
    print(f"Saved: {filename}")
    plt.close()


def plot_similarity_distribution(df, output_dir):
    """Plots the distribution of all individual action similarity scores."""
    if df is None or df.empty:
        print("Skipping plot: No data available for similarity distribution.")
        return

    plt.figure(figsize=(10, 6))
    sns.histplot(df['Similarity'], bins=20, kde=True)
    plt.title('Distribution of Individual Action Similarity Scores (All Models/Problems)')
    plt.xlabel('Similarity Percentage (%)')
    plt.ylabel('Frequency')
    plt.xlim(0, 100)

    filename = os.path.join(output_dir, "4_similarity_distribution_hist.png")
    plt.tight_layout()
    plt.savefig(filename)
    print(f"Saved: {filename}")
    plt.close()

    plt.figure(figsize=(12, 6))
    sns.boxplot(x='Similarity', data=df, palette="coolwarm", hue='Similarity', legend=False, width=0.3) # Use x for horizontal boxplot
    plt.title('Distribution of Individual Action Similarity Scores (All Models/Problems)')
    plt.xlabel('Similarity Percentage (%)')
    plt.xlim(0, 105) # Give a bit extra space

    filename = os.path.join(output_dir, "4_similarity_distribution_box.png")
    plt.tight_layout()
    plt.savefig(filename)
    print(f"Saved: {filename}")
    plt.close()

def plot_component_scores_by_model(df, output_dir):
    """Plots average component scores (params, precond, effects) per model."""
    if df is None or df.empty:
        print("Skipping plot: No data available for component score analysis.")
        return

    # Calculate average component scores per model
    comp_scores = df.groupby('Model')[['ParamScore', 'PrecondScore', 'EffectScore']].mean().reset_index()

    # Melt the DataFrame for easy plotting with seaborn
    comp_scores_melted = comp_scores.melt(id_vars='Model',
                                          var_name='Component',
                                          value_name='AverageScore')
    comp_scores_melted['Component'] = comp_scores_melted['Component'].str.replace('Score', '')


    if comp_scores_melted.empty:
         print("Skipping plot: No data after grouping/melting for component scores.")
         return

    plt.figure(figsize=(14, 8))
    barplot = sns.barplot(x='Model', y='AverageScore', hue='Component', data=comp_scores_melted, palette='Set2')

    plt.title('Average Component Similarity Scores per Model')
    plt.xlabel('Model')
    plt.ylabel('Average Component Score (Dice Coefficient)')
    plt.ylim(0, 1.0)
    plt.xticks(rotation=45, ha='right')
    plt.legend(title='Action Component')

    filename = os.path.join(output_dir, "5_avg_component_scores_per_model.png")
    plt.tight_layout()
    plt.savefig(filename)
    print(f"Saved: {filename}")
    plt.close()


# --- Main Execution ---
if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Analyze PDDL comparison results and generate plots.")
    parser.add_argument(
        "json_file",
        help="Path to the input JSON file containing comparison results.",
        default="comparison_results.json",
        nargs='?' # Make the argument optional, defaulting to comparison_results.json
    )
    parser.add_argument(
        "-o", "--output-dir",
        help="Directory to save the generated plots.",
        default="plots"
    )
    args = parser.parse_args()

    # Create output directory if it doesn't exist
    os.makedirs(args.output_dir, exist_ok=True)

    # Load and process data
    raw_data = load_data(args.json_file)
    if raw_data:
        processed_df = process_data(raw_data)

        if processed_df is not None and not processed_df.empty:
             # Generate plots
             plot_average_similarity_all_models(processed_df, args.output_dir)
             plot_similarity_by_problem_model(processed_df, args.output_dir)
             plot_deanonymized_vs_open(processed_df, args.output_dir)
             plot_similarity_distribution(processed_df, args.output_dir) # Added plot
             plot_component_scores_by_model(processed_df, args.output_dir) # Added plot
             print("\nPlot generation finished.")
        else:
             print("\nCould not generate plots due to data processing issues or empty data.")