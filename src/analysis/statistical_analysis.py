import json
import pandas as pd
import re
from scipy import stats # For statistical tests
import os

# --- Configuration ---
JSON_FILE_PATH = 'analysis_results.json'
ALPHA = 0.05 # Significance level

# --- Helper Functions (Copied/Adapted from plotting script) ---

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
    match = re.match(r"([a-zA-Z0-9._-]+?)-v\d+\.pddl", base_filename)
    if match:
        model_name = match.group(1)
    else:
        model_name = os.path.splitext(base_filename)[0]
    version = "deanonymized" if is_deanonymized else "original"
    return model_name, version

def parse_similarity_data(data):
    """
    Parses the JSON data for SUCCESSFUL comparisons
    and calculates average similarity per file.
    Returns only the data needed for analysis.
    """
    results = []
    if not data: return pd.DataFrame()
    for domain, domain_data in data.items():
        if not isinstance(domain_data, dict): continue
        for filename, file_data in domain_data.items():
            if isinstance(file_data, dict) and "error" not in file_data and "message" not in file_data:
                model_name, version = extract_model_info(filename)
                similarities = [s["similarity_percentage"] for _, s in file_data.items() if isinstance(s, dict) and "similarity_percentage" in s]
                action_count = len(similarities)
                # Only include if actions were actually compared
                if action_count > 0:
                    average_similarity = sum(similarities) / action_count
                    results.append({
                        "domain": domain, "model": model_name, "version": version,
                        "average_similarity": average_similarity
                    })
    return pd.DataFrame(results)

# --- Main Analysis Logic ---

def perform_paired_t_test(similarity_df, alpha=0.05):
    """
    Performs a paired t-test to see if deanonymized versions perform worse
    than original versions based on average similarity.
    """
    if similarity_df.empty:
        print("Statistical analysis skipped: No similarity data available.")
        return

    print("\n--- Preparing Data for Paired T-Test ---")
    # Pivot the table to get original and deanonymized scores side-by-side
    try:
        pivot_df = similarity_df.pivot_table(
            index=['model', 'domain'],
            columns='version',
            values='average_similarity'
        )
        # Ensure required columns exist after pivot
        if 'original' not in pivot_df.columns or 'deanonymized' not in pivot_df.columns:
             print("Error: Could not find both 'original' and 'deanonymized' columns after pivoting.")
             print("Available columns:", pivot_df.columns)
             return
    except Exception as e:
         print(f"Error pivoting data for t-test: {e}")
         return

    # Keep only rows where BOTH versions have a score (i.e., both succeeded)
    paired_data_df = pivot_df.dropna()

    if paired_data_df.empty or len(paired_data_df) < 2: # Need at least 2 pairs for t-test
         print(f"Statistical analysis skipped: Insufficient complete pairs ({len(paired_data_df)}) found where both original and deanonymized versions succeeded.")
         if not paired_data_df.empty:
             print("Example pair(s) found:")
             print(paired_data_df.head())
         return

    print(f"Found {len(paired_data_df)} model/domain pairs where both original and deanonymized versions succeeded.")
    print("Example pairs:")
    print(paired_data_df.head())

    # Extract the paired data
    original_scores = paired_data_df['original']
    deanonymized_scores = paired_data_df['deanonymized']

    print("\n--- Performing Paired T-Test ---")
    # Null Hypothesis (H0): Mean difference is zero (mu_orig - mu_deanon = 0)
    # Alternative Hypothesis (H1): Mean of original is greater than mean of deanonymized (mu_orig > mu_deanon)
    # This corresponds to deanonymized performing WORSE.
    try:
        t_statistic, p_value = stats.ttest_rel(
            original_scores,
            deanonymized_scores,
            alternative='greater' # One-tailed test: original > deanonymized
            )
    except Exception as e:
        print(f"Error performing t-test: {e}")
        return

    print(f"Paired T-Test Results (One-Tailed: Original > Deanonymized):")
    print(f"  Number of pairs (N): {len(paired_data_df)}")
    print(f"  Mean Similarity (Original): {original_scores.mean():.2f}%")
    print(f"  Mean Similarity (Deanonymized): {deanonymized_scores.mean():.2f}%")
    print(f"  T-statistic: {t_statistic:.4f}")
    print(f"  P-value: {p_value:.4f}")
    print(f"  Significance Level (Alpha): {alpha}")

    # Interpretation
    print("\n--- Conclusion ---")
    if p_value < alpha:
        print(f"Result: Reject the null hypothesis (p < {alpha}).")
        print("There is statistically significant evidence to suggest that the average similarity")
        print("for the original domain versions is GREATER than that of the deanonymized versions.")
        print("Conclusion: Deanonymized domains perform significantly WORSE on average.")
    else:
        print(f"Result: Fail to reject the null hypothesis (p >= {alpha}).")
        print("There is NOT statistically significant evidence to suggest that the average similarity")
        print("for the original domain versions is greater than that of the deanonymized versions.")
        print("Conclusion: We cannot conclude that deanonymized domains perform significantly worse on average.")


# --- Main Execution ---
if __name__ == "__main__":
    # Load and parse data specifically for similarity scores
    raw_data = load_json_data(JSON_FILE_PATH)
    if raw_data:
        similarity_df = parse_similarity_data(raw_data)

        if not similarity_df.empty:
            perform_paired_t_test(similarity_df, alpha=ALPHA)
        else:
            print("\nNo similarity data parsed. Cannot perform statistical analysis.")

    print("\n--- Statistical Analysis Script Finished ---")