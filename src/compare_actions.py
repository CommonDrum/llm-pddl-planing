#!/usr/bin/env python3
# compare_actions.py
#
# PDDL Action Comparison Tool
# ---------------------------
# This script compares two PDDL domain files by analyzing actions and their components.
# It produces a similarity report showing how well actions match between the files.
#
# Key features:
# - Case-insensitive comparison of PDDL elements (handles HANDEMPTY vs handempty)
# - Detailed breakdown of similarity for parameters, preconditions, and effects
# - Support for markdown-formatted PDDL files (like those produced by LLMs)
# - Handling of action blocks with robust parsing of nested expressions
#
# Usage:
#   python3 compare_actions.py baseline.pddl comparison.pddl [--output report.txt]
#
# Output includes:
# - Overall action coverage percentage
# - Missing and extra actions
# - Per-action similarity scores for parameters, preconditions, and effects
import re
import os
import argparse
from typing import Dict, List, Tuple, Set

def extract_actions(filepath: str) -> List[Dict]:
    """
    Parse a PDDL domain file to extract detailed action information.
    
    Args:
        filepath: Path to the PDDL domain file
        
    Returns:
        List of dictionaries, each containing details about an action
    """
    with open(filepath, 'r') as file:
        content = file.read()
    
    # Remove markdown formatting if present (for files starting with ```pddl)
    content = re.sub(r'^```pddl\s*', '', content)
    content = re.sub(r'\s*```$', '', content)
    
    # Extract all action blocks
    actions = []
    action_start_pattern = r'\(:action\s+([\w-]+)'
    action_starts = re.finditer(action_start_pattern, content, re.DOTALL)
    
    # Get indices of action starts
    start_indices = [match.start() for match in action_starts]
    
    # Add end of content as the final endpoint
    start_indices.append(len(content))
    
    # Process each action block
    for i in range(len(start_indices) - 1):
        start_idx = start_indices[i]
        end_idx = start_indices[i + 1]
        action_text = content[start_idx:end_idx]
        
        # Extract action name
        name_match = re.search(r'\(:action\s+([\w-]+)', action_text)
        if not name_match:
            continue
        name = name_match.group(1)
        
        # Extract parameters
        parameters = []
        params_match = re.search(r':parameters\s*\(\s*(.*?)\s*\)', action_text, re.DOTALL)
        if params_match:
            params_text = params_match.group(1).strip()
            # Match parameters including type information if present
            param_matches = re.finditer(r'\?[\w-]+(?:\s+-\s+[\w-]+)?', params_text)
            for param in param_matches:
                parameters.append(param.group(0).strip())
        
        # Extract preconditions
        preconditions = []
        precond_match = re.search(r':precondition\s*\(\s*(.*?)\s*\)(?=\s*:effect|\s*\)$)', action_text, re.DOTALL)
        if precond_match:
            precond_text = precond_match.group(1).strip()
            
            # Handle case where precondition is not wrapped in 'and'
            if not precond_text.startswith('and'):
                # If it's a single predicate, add it directly
                if precond_text.startswith('('):
                    preconditions.append(precond_text)
                else:
                    # Might be a simple predicate without 'and'
                    preconditions.append(precond_text)
            else:
                # For 'and' expressions, extract each predicate
                # First, remove the 'and' and get the content inside
                inner_content = precond_text[3:].strip()
                
                # Extract nested expressions
                nesting_level = 0
                current_expr = ""
                for char in inner_content:
                    if char == '(':
                        nesting_level += 1
                        current_expr += char
                    elif char == ')':
                        nesting_level -= 1
                        current_expr += char
                        if nesting_level == 0 and current_expr:
                            preconditions.append(current_expr.strip())
                            current_expr = ""
                    else:
                        if nesting_level > 0 or current_expr:  # Add char if inside an expression
                            current_expr += char
        
        # Extract effects
        effects = []
        effect_match = re.search(r':effect\s*\(\s*(.*?)\s*\)(?=\s*\)$|\s*$)', action_text, re.DOTALL)
        if effect_match:
            effect_text = effect_match.group(1).strip()
            
            # Handle case where effect is not wrapped in 'and'
            if not effect_text.startswith('and'):
                # If it's a single effect, add it directly
                if effect_text.startswith('('):
                    effects.append(effect_text)
                else:
                    # Might be a simple effect without 'and'
                    effects.append(effect_text)
            else:
                # For 'and' expressions, extract each effect
                # First, remove the 'and' and get the content inside
                inner_content = effect_text[3:].strip()
                
                # Extract nested expressions
                nesting_level = 0
                current_expr = ""
                for char in inner_content:
                    if char == '(':
                        nesting_level += 1
                        current_expr += char
                    elif char == ')':
                        nesting_level -= 1
                        current_expr += char
                        if nesting_level == 0 and current_expr:
                            effects.append(current_expr.strip())
                            current_expr = ""
                    else:
                        if nesting_level > 0 or current_expr:  # Add char if inside an expression
                            current_expr += char
        
        actions.append({
            'name': name,
            'parameters': parameters,
            'preconditions': preconditions,
            'effects': effects
        })
    
    return actions

def normalize_element(element: str) -> str:
    """
    Normalize a PDDL element for case-insensitive comparison.
    
    Args:
        element: The element string to normalize
        
    Returns:
        Normalized string (lowercase)
    """
    return element.lower()

def calculate_similarity(baseline_elements: List[str], comparison_elements: List[str]) -> Tuple[float, int, int]:
    """
    Calculate similarity between two lists of elements, ignoring case.
    
    Args:
        baseline_elements: List of elements from the baseline
        comparison_elements: List of elements to compare against the baseline
        
    Returns:
        Tuple of (similarity percentage, count of matching elements, total baseline elements)
    """
    # Convert all elements to lowercase for case-insensitive comparison
    normalized_baseline = [normalize_element(elem) for elem in baseline_elements]
    normalized_comparison = [normalize_element(elem) for elem in comparison_elements]
    
    # Create sets for comparison
    baseline_set = set(normalized_baseline)
    comparison_set = set(normalized_comparison)
    
    matching_elements = baseline_set.intersection(comparison_set)
    
    if not baseline_elements:
        return 100.0, 0, 0
    
    similarity = (len(matching_elements) / len(baseline_elements)) * 100
    return similarity, len(matching_elements), len(baseline_elements)

def compare_actions(baseline_actions: List[Dict], comparison_actions: List[Dict]) -> Dict:
    """
    Compare actions between baseline and comparison domain files.
    
    Args:
        baseline_actions: List of action dictionaries from the baseline file
        comparison_actions: List of action dictionaries from the comparison file
        
    Returns:
        Dictionary with comparison results
    """
    # Create a mapping of action names to actions for easier lookup
    baseline_map = {action['name']: action for action in baseline_actions}
    comparison_map = {action['name']: action for action in comparison_actions}
    
    # Calculate overall action coverage
    baseline_action_names = set(baseline_map.keys())
    comparison_action_names = set(comparison_map.keys())
    matching_action_names = baseline_action_names.intersection(comparison_action_names)
    
    action_coverage = (len(matching_action_names) / len(baseline_action_names)) * 100 if baseline_action_names else 100
    
    # Compare each matching action in detail
    action_details = {}
    for action_name in matching_action_names:
        baseline_action = baseline_map[action_name]
        comparison_action = comparison_map[action_name]
        
        # Compare parameters
        param_similarity, param_matches, param_total = calculate_similarity(
            baseline_action['parameters'],
            comparison_action['parameters']
        )
        
        # Compare preconditions
        precond_similarity, precond_matches, precond_total = calculate_similarity(
            baseline_action['preconditions'],
            comparison_action['preconditions']
        )
        
        # Compare effects
        effect_similarity, effect_matches, effect_total = calculate_similarity(
            baseline_action['effects'],
            comparison_action['effects']
        )
        
        # Calculate overall action similarity
        total_elements = len(baseline_action['parameters']) + len(baseline_action['preconditions']) + len(baseline_action['effects'])
        total_matches = param_matches + precond_matches + effect_matches
        
        action_similarity = (total_matches / total_elements) * 100 if total_elements else 100
        
        action_details[action_name] = {
            'overall_similarity': action_similarity,
            'parameters': {
                'similarity': param_similarity,
                'matches': param_matches,
                'total': param_total
            },
            'preconditions': {
                'similarity': precond_similarity,
                'matches': precond_matches,
                'total': precond_total
            },
            'effects': {
                'similarity': effect_similarity,
                'matches': effect_matches,
                'total': effect_total
            }
        }
    
    # Calculate missing and extra actions
    missing_actions = baseline_action_names.difference(comparison_action_names)
    extra_actions = comparison_action_names.difference(baseline_action_names)
    
    return {
        'action_coverage': action_coverage,
        'matching_actions': len(matching_action_names),
        'total_baseline_actions': len(baseline_action_names),
        'missing_actions': list(missing_actions),
        'extra_actions': list(extra_actions),
        'action_details': action_details
    }

def generate_report(comparison_results: Dict, baseline_file: str, comparison_file: str) -> str:
    """
    Generate a readable report from the comparison results.
    
    Args:
        comparison_results: Dictionary with comparison results
        baseline_file: Path to the baseline file
        comparison_file: Path to the comparison file
        
    Returns:
        Formatted report string
    """
    report = []
    report.append(f"Action Comparison Report")
    report.append(f"=======================")
    report.append(f"Baseline file: {os.path.basename(baseline_file)}")
    report.append(f"Comparison file: {os.path.basename(comparison_file)}")
    report.append(f"")
    
    # Overall statistics
    report.append(f"Overall Statistics:")
    report.append(f"------------------")
    report.append(f"Action coverage: {comparison_results['action_coverage']:.2f}% ({comparison_results['matching_actions']}/{comparison_results['total_baseline_actions']})")
    
    if comparison_results['missing_actions']:
        report.append(f"Missing actions: {', '.join(comparison_results['missing_actions'])}")
    
    if comparison_results['extra_actions']:
        report.append(f"Extra actions: {', '.join(comparison_results['extra_actions'])}")
    
    report.append(f"")
    
    # Action details
    report.append(f"Action Details:")
    report.append(f"--------------")
    
    for action_name, details in comparison_results['action_details'].items():
        report.append(f"Action: {action_name}")
        report.append(f"  Overall similarity: {details['overall_similarity']:.2f}%")
        
        report.append(f"  Parameters: {details['parameters']['similarity']:.2f}% ({details['parameters']['matches']}/{details['parameters']['total']})")
        report.append(f"  Preconditions: {details['preconditions']['similarity']:.2f}% ({details['preconditions']['matches']}/{details['preconditions']['total']})")
        report.append(f"  Effects: {details['effects']['similarity']:.2f}% ({details['effects']['matches']}/{details['effects']['total']})")
        
        report.append(f"")
    
    return "\n".join(report)

def main():
    parser = argparse.ArgumentParser(description='Compare actions between two PDDL domain files')
    parser.add_argument('baseline_file', help='Path to the baseline PDDL domain file')
    parser.add_argument('comparison_file', help='Path to the comparison PDDL domain file')
    parser.add_argument('--output', '-o', help='Output file for the report (default: stdout)')
    
    args = parser.parse_args()
    
    # Extract actions from both files
    baseline_actions = extract_actions(args.baseline_file)
    comparison_actions = extract_actions(args.comparison_file)
    
    # Compare actions
    comparison_results = compare_actions(baseline_actions, comparison_actions)
    
    # Generate report
    report = generate_report(comparison_results, args.baseline_file, args.comparison_file)
    
    # Output report
    if args.output:
        with open(args.output, 'w') as f:
            f.write(report)
        print(f"Report written to {args.output}")
    else:
        print(report)

if __name__ == "__main__":
    main()