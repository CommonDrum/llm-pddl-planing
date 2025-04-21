# simple_pddl_string_comparison.py

import argparse
import json
import re
import difflib
import sys
from typing import List, Dict, Optional, Tuple

def find_balanced_parentheses(text: str, start_index: int) -> int:
    """Finds the index of the closing parenthesis matching the one at start_index."""
    open_count = 0
    for i in range(start_index, len(text)):
        if text[i] == '(':
            open_count += 1
        elif text[i] == ')':
            open_count -= 1
            if open_count == 0:
                return i
    return -1 # Not found or unbalanced

def parse_domain_simple(domain_text: str) -> Dict[str, Dict[str, Optional[str]]]:
    """
    Parses a PDDL domain string to extract actions and their components as strings.
    Uses regex and basic parenthesis balancing. Less robust than a full parser.
    Returns a dictionary: {action_name_lower: {'name': original_name, 'parameters': str|None, ...}}
    """
    actions = {}
    # Find action definitions: (:action NAME ... )
    # This regex finds the start, name, and the opening parenthesis of the body
    for match in re.finditer(r'\(\s*:action\s+(?P<name>[a-zA-Z0-9_-]+)\s*', domain_text, re.IGNORECASE):
        action_name = match.group('name')
        body_start_index = match.end() # Position right after action name and whitespace

        # Find the full action block by balancing parentheses from the start of the action definition
        action_block_start = match.start()
        action_block_end = find_balanced_parentheses(domain_text, action_block_start)

        if action_block_end == -1:
            print(f"Warning: Could not find matching closing parenthesis for action '{action_name}'. Skipping.", file=sys.stderr)
            continue

        action_block_text = domain_text[body_start_index:action_block_end]

        # Extract components using regex within the action block text
        # Parameters: :parameters (...)
        param_match = re.search(r':parameters\s*\((.*?)\)', action_block_text, re.IGNORECASE | re.DOTALL)
        parameters_str = param_match.group(1).strip() if param_match else None

        # Precondition: :precondition ( BODY ) OR :precondition ATOM
        precond_match = re.search(r':precondition\s*(\(.+\)|\S+)', action_block_text, re.IGNORECASE | re.DOTALL)
        precondition_str = precond_match.group(1).strip() if precond_match else None

        # Effect: :effect ( BODY ) OR :effect ATOM
        effect_match = re.search(r':effect\s*(\(.+\)|\S+)', action_block_text, re.IGNORECASE | re.DOTALL)
        effect_str = effect_match.group(1).strip() if effect_match else None

        # Store with lowercase name as key, include original name
        actions[action_name.lower()] = {
            'name': action_name,
            'parameters': parameters_str,
            'precondition': precondition_str,
            'effect': effect_str
        }

    return actions

def string_similarity_ratio(str1: Optional[str], str2: Optional[str]) -> float:
    """Calculates similarity ratio using SequenceMatcher, handling None inputs."""
    s1 = str1 if str1 is not None else ""
    s2 = str2 if str2 is not None else ""
    matcher = difflib.SequenceMatcher(None, s1, s2, autojunk=False) # Set autojunk=False for potentially repetitive PDDL
    return matcher.ratio()

def compare_pddl_domains_simple(domain_file1: str, domain_file2: str) -> dict:
    """
    Compares actions between two PDDL domain files using simple string comparison.

    Args:
        domain_file1: Path to the first PDDL domain file.
        domain_file2: Path to the second PDDL domain file.

    Returns:
        A dictionary containing comparison results for each matching action pair.
    """
    results = {}

    try:
        print(f"Reading domain file: {domain_file1}")
        with open(domain_file1, "r") as f:
            domain1_text = f.read()
        print(f"Reading domain file: {domain_file2}")
        with open(domain_file2, "r") as f:
            domain2_text = f.read()
    except IOError as e:
        print(f"Error reading files: {e}", file=sys.stderr)
        return {"error": f"Could not read input files: {e}"}

    print("Parsing domain 1 (simple)...")
    actions1 = parse_domain_simple(domain1_text)
    print(f"Found {len(actions1)} actions in {domain_file1}")

    print("Parsing domain 2 (simple)...")
    actions2 = parse_domain_simple(domain2_text)
    print(f"Found {len(actions2)} actions in {domain_file2}")


    # --- Action Identification & Matching ---
    common_action_names = set(actions1.keys()).intersection(set(actions2.keys()))
    print(f"Found {len(common_action_names)} common action names (case-insensitive).")

    # --- Component Comparison & Similarity Measurement ---
    for name_lower in sorted(list(common_action_names)):
        action1_data = actions1[name_lower]
        action2_data = actions2[name_lower]

        # Compare parameter strings
        param_similarity = string_similarity_ratio(action1_data['parameters'], action2_data['parameters'])

        # Compare precondition strings
        precond_similarity = string_similarity_ratio(action1_data['precondition'], action2_data['precondition'])

        # Compare effect strings
        effect_similarity = string_similarity_ratio(action1_data['effect'], action2_data['effect'])

        # Overall Similarity (Arithmetic Mean)
        overall_similarity = (param_similarity + precond_similarity + effect_similarity) / 3.0
        similarity_percentage = overall_similarity * 100.0

        # Store results - use original action names for clarity
        original_name1 = action1_data['name']
        original_name2 = action2_data['name']
        action_key = f"{original_name1} <-> {original_name2}" # Key reflects both potentially cased names

        results[action_key] = {
            "similarity_percentage": round(similarity_percentage, 2),
            "component_scores (string ratio)": { # Indicate metric used
                 "parameters": round(param_similarity, 3),
                 "preconditions": round(precond_similarity, 3),
                 "effects": round(effect_similarity, 3),
            },
            "files": [domain_file1, domain_file2]
        }
        print(f"Compared '{original_name1}' <-> '{original_name2}': Similarity {similarity_percentage:.2f}%")

    if not common_action_names:
         print("No actions with matching names found between the two domains.")
         results["message"] = "No actions with matching names found."

    return results

if __name__ == "__main__":
    arg_parser = argparse.ArgumentParser(
        description="Compare actions between two PDDL domain files using simple string similarity."
    )
    arg_parser.add_argument("domain_file1", help="Path to the first PDDL domain file.")
    arg_parser.add_argument("domain_file2", help="Path to the second PDDL domain file.")
    arg_parser.add_argument(
        "-o", "--output", help="Optional path to save the results in JSON format.", default=None
    )

    args = arg_parser.parse_args()

    comparison_results = compare_pddl_domains_simple(args.domain_file1, args.domain_file2)

    # --- Output Generation ---
    output_json = json.dumps(comparison_results, indent=4)

    if args.output:
        try:
            with open(args.output, 'w') as f:
                f.write(output_json)
            print(f"\nComparison results saved to {args.output}")
        except IOError as e:
            print(f"\nError saving results to {args.output}: {e}", file=sys.stderr)
            print("\nComparison Results (JSON):")
            print(output_json)
    else:
        print("\nComparison Results (JSON):")
        print(output_json)

    print("\nNote: This script uses a simplified parser focusing on action blocks.")
    print("It compares parameters, preconditions, and effects as raw strings using difflib.")
    print("Results may differ significantly from structural comparison methods.")
    print("It is likely to ignore errors outside action definitions (e.g., missing requirements).")