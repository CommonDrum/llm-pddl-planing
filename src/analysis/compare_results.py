import json
import pandas as pd
import os
import re # For extracting model names
import string # For cleaning filenames
import itertools # For creating all combinations

# --- Add this section to set the backend ---
import matplotlib
matplotlib.use('Agg') # Use a non-interactive backend suitable for saving files
# --- End of backend setting section ---

import matplotlib.pyplot as plt
import matplotlib.patches as mpatches # For custom legends
import seaborn as sns


# --- Configuration ---
JSON_FILE_PATH = 'analysis_results.json'
OUTPUT_DIR = 'plots' # Directory to save plots
PLOT1_FILENAME = os.path.join(OUTPUT_DIR, 'model_comparison_original.png')
# PLOT2_FILENAME base name used in the loop
# PLOT3_FILENAME base name used in the loop for error reports

# --- Color Mapping for Outcomes ---
OUTCOME_COLORS = {
    "Success": "lightgreen",
    "Parsing Error": "salmon",
    "Message": "lightskyblue", # For messages like "No actions found"
    "No Data": "lightgrey"     # For missing files/entries
}


# --- Helper Functions ---

def load_json_data(filepath):
    """Loads JSON data from a file."""
    try:
        with open(filepath, 'r') as f:
            data = json.load(f)
        print(f"Successfully loaded data from {filepath}")
        return data
    except FileNotFoundError:
        print(f"Error: JSON file not found at {filepath}")
        return None
    except json.JSONDecodeError:
        print(f"Error: Could not decode JSON from {filepath}")
        return None

def extract_model_info(filename):
    """Extracts model name and version (original/deanonymized) from filename."""
    is_deanonymized = filename.startswith("deanonymized-")
    base_filename = filename.replace("deanonymized-", "")

    # Try to extract model name more robustly
    match = re.match(r"([a-zA-Z0-9._-]+?)-v\d+\.pddl", base_filename)
    if match:
        model_name = match.group(1)
    else:
        model_name = os.path.splitext(base_filename)[0]

    version = "deanonymized" if is_deanonymized else "original"
    return model_name, version

def sanitize_filename(name):
    """Removes or replaces characters unsuitable for filenames."""
    valid_chars = "-_.() %s%s" % (string.ascii_letters, string.digits)
    cleaned_name = ''.join(c for c in name if c in valid_chars)
    cleaned_name = cleaned_name.replace(' ', '_')
    cleaned_name = cleaned_name.strip('.')
    return cleaned_name


def parse_similarity_data(data):
    """
    Parses the JSON data for SUCCESSFUL comparisons
    and calculates average similarity per file.
    """
    results = []
    if not data:
        return pd.DataFrame()

    for domain, domain_data in data.items():
        if not isinstance(domain_data, dict):
            # print(f"Warning: Skipping domain '{domain}' in similarity parsing due to unexpected data format.")
            continue

        for filename, file_data in domain_data.items():
            # Only process if NOT error and NOT message
            if isinstance(file_data, dict) and "error" not in file_data and "message" not in file_data:
                model_name, version = extract_model_info(filename)
                similarities = []
                action_count = 0

                for action_comparison, scores in file_data.items():
                    if isinstance(scores, dict) and "similarity_percentage" in scores:
                        similarities.append(scores["similarity_percentage"])
                        action_count += 1

                # Include runs even if similarity is 0, as long as parsing succeeded and actions were expected
                # Exclude only if NO valid actions were found at all in a success file (action_count == 0)
                # if action_count > 0:
                average_similarity = sum(similarities) / action_count if action_count > 0 else 0.0
                results.append({
                    "domain": domain,
                    "model": model_name,
                    "version": version,
                    #"filename": filename, # Less needed after merging
                    "average_similarity": average_similarity,
                    #"action_count": action_count
                })
            # Skip files with errors or messages for *similarity* calculation
    return pd.DataFrame(results)

def parse_outcomes_data(data):
    """
    Parses the JSON data to determine the outcome (Success, Error, Message)
    for every file entry found. Returns df and lists of all unique items found.
    """
    outcomes = []
    all_domains = set()
    all_models = set()
    all_versions = set()

    if not data:
        return pd.DataFrame(), [], [], []

    for domain, domain_data in data.items():
         if not isinstance(domain_data, dict):
            print(f"Warning: Skipping domain '{domain}' in outcome parsing due to unexpected data format.")
            continue
         all_domains.add(domain)
         for filename, file_data in domain_data.items():
            model_name, version = extract_model_info(filename)
            all_models.add(model_name)
            all_versions.add(version)
            outcome = "Success" # Default assumption

            if not isinstance(file_data, dict):
                outcome = "Parsing Error"
                # print(f"Warning: Unexpected data format for {domain}/{filename}, marking as Parsing Error.")
            elif "error" in file_data:
                outcome = "Parsing Error"
            elif "message" in file_data:
                outcome = "Message"

            outcomes.append({
                "domain": domain,
                "model": model_name,
                "version": version,
                "outcome": outcome
            })

    # Convert sets to sorted lists for consistent ordering
    return pd.DataFrame(outcomes), sorted(list(all_domains)), sorted(list(all_models)), sorted(list(all_versions))


def plot_model_comparison(df_sim, all_domains, output_filename):
    """
    Plots comparison of models on original domains.
    Ensures all domains are shown.
    """
    if df_sim.empty:
        print("Cannot generate Plot 1: No similarity data available.")
        return

    df_original = df_sim[df_sim['version'] == 'original'].copy()

    if df_original.empty:
        print("Cannot generate Plot 1: No similarity data available for original domains after filtering.")
        return

    plt.figure(figsize=(15, 8))
    ax = sns.barplot(
        data=df_original,
        x='domain',
        y='average_similarity',
        hue='model',
        palette='viridis',
        order=all_domains # Ensure all domains are plotted in consistent order
        )

    ax.set_title('Model Performance Comparison (Original Domains)')
    ax.set_ylabel('Average Similarity Percentage (%)')
    ax.set_xlabel('Domain')
    plt.xticks(rotation=45, ha='right')
    ax.set_ylim(0, 105)
    ax.legend(title='Model', bbox_to_anchor=(1.02, 1), loc='upper left', borderaxespad=0.)
    plt.tight_layout(rect=[0, 0, 0.85, 1])

    try:
        plt.savefig(output_filename, dpi=300, bbox_inches='tight')
        print(f"Plot 1 saved to {output_filename}")
    except Exception as e:
        print(f"Error saving Plot 1: {e}")
    plt.close()


def plot_original_vs_deanonymized_separate(outcomes_df, similarity_df, all_domains, all_models, all_versions, output_dir):
    """
    Plots comparison between original and deanonymized versions for each model,
    saving each model's plot to a separate file. Includes all models and domains,
    showing 0 similarity for failures or missing data.
    """
    if outcomes_df.empty:
        print("Cannot generate Original vs Deanonymized plots: No outcome data available.")
        return

    print(f"\nGenerating separate Original vs Deanonymized plots for ALL models: {all_models}")

    # Create the full grid of all possible combinations
    all_combinations = list(itertools.product(all_domains, all_models, all_versions))
    full_grid_df = pd.DataFrame(all_combinations, columns=['domain', 'model', 'version'])

    # Merge with actual outcomes (to know which runs existed at all)
    merged_outcomes = pd.merge(full_grid_df, outcomes_df, on=['domain', 'model', 'version'], how='left')
    # Keep 'outcome' for potential future use, maybe plot styling based on failure type?

    # Merge with similarity scores (only available for successful runs)
    # Use the full grid + outcomes as the left table
    merged_plot_data = pd.merge(merged_outcomes, similarity_df, on=['domain', 'model', 'version'], how='left')

    # Fill missing similarity scores with 0 (representing failures, no data, or 0% success)
    merged_plot_data['average_similarity'] = merged_plot_data['average_similarity'].fillna(0.0)

    # --- Plotting Loop ---
    for model_name in all_models:
        print(f"  Generating plot for model: {model_name}")
        # Filter the fully merged data for the current model
        df_model_plot = merged_plot_data[merged_plot_data['model'] == model_name].copy()

        if df_model_plot.empty:
             print(f"  Skipping model {model_name}: No data found even in the full grid (unexpected).")
             continue

        fig, ax = plt.subplots(figsize=(12, 6))
        sns.barplot(
            data=df_model_plot,
            x='domain',
            y='average_similarity',
            hue='version',
            palette={'original': 'skyblue', 'deanonymized': 'lightcoral'},
            ax=ax,
            order=all_domains, # Ensure all domains are plotted
            hue_order=sorted(list(all_versions)) # Ensure consistent hue order
        )
        ax.set_title(f'Original vs. Deanonymized Performance: {model_name}')
        ax.set_ylabel('Average Similarity Percentage (%)')
        ax.set_xlabel('Domain')
        ax.tick_params(axis='x', rotation=45, labelsize=9)
        ax.set_ylim(0, 105)
        ax.legend(title='Version')
        plt.tight_layout()

        safe_model_name = sanitize_filename(model_name)
        output_filename = os.path.join(output_dir, f'original_vs_deanonymized_{safe_model_name}.png')

        try:
            plt.savefig(output_filename, dpi=300, bbox_inches='tight')
            print(f"  Plot saved to {output_filename}")
        except Exception as e:
            print(f"  Error saving plot for {model_name}: {e}")
        plt.close(fig)


def plot_error_report_separate(outcomes_df, all_domains, all_models, all_versions, output_dir):
    """
    Generates a heatmap-style error report for each model across all domains.
    """
    if outcomes_df.empty:
        print("Cannot generate Error Report plots: No outcome data available.")
        return

    # Create the full grid of all possible combinations
    all_combinations = list(itertools.product(all_domains, all_models, all_versions))
    full_grid_df = pd.DataFrame(all_combinations, columns=['domain', 'model', 'version'])

    # Merge with actual outcomes, filling missing as 'No Data'
    merged_df = pd.merge(full_grid_df, outcomes_df, on=['domain', 'model', 'version'], how='left')
    merged_df['outcome'] = merged_df['outcome'].fillna("No Data")

    # Map outcomes to numerical values for heatmap coloring
    outcome_map = {name: i for i, name in enumerate(OUTCOME_COLORS.keys())}
    merged_df['outcome_val'] = merged_df['outcome'].map(outcome_map)

    # Get colors in the correct order for the colormap
    cmap_colors = [OUTCOME_COLORS[name] for name in outcome_map.keys()]
    custom_cmap = matplotlib.colors.ListedColormap(cmap_colors)

    print(f"\nGenerating separate Error Report plots for models: {all_models}")

    for model_name in all_models:
        print(f"  Generating error report for model: {model_name}")
        df_model = merged_df[merged_df['model'] == model_name].copy()

        if df_model.empty:
             print(f"  Skipping model {model_name}: No data found for this model.")
             continue

        try:
            pivot_df = df_model.pivot_table(
                index='domain', columns='version', values='outcome_val', aggfunc='first'
            )
            # Ensure all domains and versions are present
            pivot_df = pivot_df.reindex(index=all_domains, columns=all_versions)
        except Exception as e:
             print(f"  Error creating pivot table for {model_name}: {e}")
             continue

        fig, ax = plt.subplots(figsize=(10, max(6, len(all_domains) * 0.5)))

        sns.heatmap(
            pivot_df, cmap=custom_cmap, annot=False, linewidths=0.5, linecolor='black',
            cbar=False, ax=ax, vmin=min(outcome_map.values()), vmax=max(outcome_map.values())
        )
        ax.set_title(f'Outcome Report: {model_name}')
        ax.set_xlabel('Version')
        ax.set_ylabel('Domain')
        ax.tick_params(axis='x', rotation=0)
        ax.tick_params(axis='y', rotation=0)

        patches = [mpatches.Patch(color=color, label=label) for label, color in OUTCOME_COLORS.items()]
        ax.legend(handles=patches, bbox_to_anchor=(1.02, 1), loc='upper left', title="Outcome")

        plt.tight_layout(rect=[0, 0, 0.85, 1])

        safe_model_name = sanitize_filename(model_name)
        output_filename = os.path.join(output_dir, f'error_report_{safe_model_name}.png')

        try:
            plt.savefig(output_filename, dpi=300, bbox_inches='tight')
            print(f"  Plot saved to {output_filename}")
        except Exception as e:
            print(f"  Error saving error report for {model_name}: {e}")
        plt.close(fig)

def plot_average_performance_and_differences(similarity_df, output_dir):
    """
    Plots the average performance across all models and the average difference
    between deanonymized and original versions per model.
    """
    if similarity_df.empty:
        print("Cannot generate average performance plots: No similarity data available.")
        return

    # Calculate average performance per version
    avg_performance = similarity_df.groupby('version')['average_similarity'].mean().reset_index()
    
    # Calculate average difference between versions per model
    # First pivot the data to get original and deanonymized side by side
    pivot_df = similarity_df.pivot_table(
        index=['domain', 'model'],
        columns='version',
        values='average_similarity'
    ).reset_index()
    
    # Calculate the difference per model
    pivot_df['difference'] = pivot_df['deanonymized'] - pivot_df['original']
    avg_difference_per_model = pivot_df.groupby('model')['difference'].mean().reset_index()

    # Create the plot
    plt.figure(figsize=(15, 6))
    
    # Plot average performance
    plt.subplot(1, 2, 1)
    sns.barplot(data=avg_performance, x='version', y='average_similarity', palette={'original': 'skyblue', 'deanonymized': 'lightcoral'})
    plt.title('Average Performance by Version')
    plt.ylabel('Average Similarity Percentage (%)')
    plt.ylim(0, 100)
    
    # Plot average difference per model
    plt.subplot(1, 2, 2)
    sns.barplot(data=avg_difference_per_model, x='model', y='difference', palette='viridis')
    plt.title('Average Difference per Model\n(Deanonymized - Original)')
    plt.ylabel('Difference in Similarity Percentage (%)')
    plt.xlabel('Model')
    plt.xticks(rotation=45, ha='right')
    plt.axhline(y=0, color='black', linestyle='-', linewidth=0.5)
    
    plt.tight_layout()
    
    # Save the plot
    output_filename = os.path.join(output_dir, 'average_performance_and_differences.png')
    try:
        plt.savefig(output_filename, dpi=300, bbox_inches='tight')
        print(f"Average performance plot saved to {output_filename}")
    except Exception as e:
        print(f"Error saving average performance plot: {e}")
    plt.close()

# --- Main Execution ---
if __name__ == "__main__":
    os.makedirs(OUTPUT_DIR, exist_ok=True)

    raw_data = load_json_data(JSON_FILE_PATH)
    if raw_data:
        # Parse for both similarity (successful runs) and outcomes (all runs)
        similarity_df = parse_similarity_data(raw_data)
        outcomes_df, all_domains, all_models, all_versions = parse_outcomes_data(raw_data)

        # Ensure all_versions has a consistent order if needed elsewhere, e.g., ['original', 'deanonymized']
        all_versions = sorted(list(all_versions), key=lambda x: (x != 'original', x))


        if not similarity_df.empty:
            print("\n--- Parsed Similarity Data Overview ---")
            print(similarity_df[['domain', 'model', 'version', 'average_similarity']].head())
            
            # Add the new plot for average performance and differences
            plot_average_performance_and_differences(similarity_df.copy(), OUTPUT_DIR)
        else:
            print("\n--- No successful similarity data parsed ---")

        if not outcomes_df.empty:
             print("\n--- Parsed Outcome Data Overview ---")
             print(outcomes_df.head())
             print(f"All Domains Found: {len(all_domains)} ({all_domains[0]}...)")
             print(f"All Models Found: {len(all_models)} ({all_models})")
             print(f"All Versions Found: {all_versions}")


             # --- Generate Plots ---
             print("\n--- Generating Plots ---")

             # Plot 1: Model comparison on originals (using similarity_df)
             # Pass all_domains to ensure consistency
             plot_model_comparison(similarity_df.copy(), all_domains, PLOT1_FILENAME)

             # Plot 2: Original vs Deanonymized (separate files)
             # Pass outcomes_df AND similarity_df, plus all lists
             plot_original_vs_deanonymized_separate(
                 outcomes_df.copy(), similarity_df.copy(),
                 all_domains, all_models, all_versions,
                 OUTPUT_DIR
                 )

             # Plot 3: Error Reports (separate files, using outcomes_df and all lists)
             plot_error_report_separate(
                 outcomes_df.copy(),
                 all_domains, all_models, all_versions,
                 OUTPUT_DIR
                 )

             print("\n--- Script Finished ---")

        else:
             print("Error: No outcome data could be parsed from the JSON.")