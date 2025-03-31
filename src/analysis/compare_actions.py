#!/usr/bin/env python3
# compare_actions.py
#
# PDDL Action Comparison Tool
# ---------------------------
# This script compares two PDDL domain files by analyzing actions and their components.
# It produces structured data for similarity analysis between the files.
#
# Key features:
# - Case-insensitive comparison of PDDL elements (handles HANDEMPTY vs handempty)
# - Detailed breakdown of similarity for parameters, preconditions, and effects
# - Support for markdown-formatted PDDL files (like those produced by LLMs)
# - Handling of action blocks with robust parsing of nested expressions
# - Output as structured JSON data for further analysis
#
# Usage:
#   python3 compare_actions.py baseline.pddl comparison.pddl [--output report.json] [--format json|text]
#
# Output includes:
# - Overall action coverage percentage
# - Missing and extra actions
# - Per-action similarity scores for parameters, preconditions, and effects
import re
import os
import json
import argparse
import datetime
from dataclasses import dataclass, field, asdict
from typing import Dict, List, Tuple, Set, Optional, Any

@dataclass
class ElementComparison:
    """Comparison metrics for a specific element type (parameters, preconditions, effects)"""
    similarity: float
    matches: int
    total: int
    unique_elements: List[str] = field(default_factory=list)
    missing_elements: List[str] = field(default_factory=list)
    extra_elements: List[str] = field(default_factory=list)
    
@dataclass
class ActionComparison:
    """Comparison metrics for a single action"""
    overall_similarity: float
    parameters: ElementComparison
    preconditions: ElementComparison
    effects: ElementComparison
    baseline_action: Dict = field(default_factory=dict)
    comparison_action: Dict = field(default_factory=dict)

@dataclass
class ComparisonResults:
    """Root data structure for comparison results"""
    # Overall metrics
    action_coverage: float
    matching_actions: int
    total_baseline_actions: int
    total_comparison_actions: int
    
    # Action lists
    missing_actions: List[str]
    extra_actions: List[str]
    
    # Action details
    action_details: Dict[str, ActionComparison]
    
    # Metadata
    baseline_file: str
    comparison_file: str
    timestamp: str = field(default_factory=lambda: datetime.datetime.now().isoformat())
    
    def to_dict(self) -> Dict:
        """Convert to dictionary for serialization"""
        return asdict(self)
    
    def to_json(self, pretty: bool = True) -> str:
        """Convert to JSON string"""
        if pretty:
            return json.dumps(self.to_dict(), indent=2)
        return json.dumps(self.to_dict())
    
    def save_json(self, output_path: str, pretty: bool = True) -> None:
        """Save results to JSON file"""
        with open(output_path, 'w') as f:
            if pretty:
                json.dump(self.to_dict(), f, indent=2)
            else:
                json.dump(self.to_dict(), f)
    
    def get_summary(self) -> Dict[str, Any]:
        """Get a simplified summary of the comparison results"""
        # Calculate average similarities
        action_similarities = [details.overall_similarity for details in self.action_details.values()]
        param_similarities = [details.parameters.similarity for details in self.action_details.values()]
        precond_similarities = [details.preconditions.similarity for details in self.action_details.values()]
        effect_similarities = [details.effects.similarity for details in self.action_details.values()]
        
        avg_action_similarity = sum(action_similarities) / len(action_similarities) if action_similarities else 0
        avg_param_similarity = sum(param_similarities) / len(param_similarities) if param_similarities else 0 
        avg_precond_similarity = sum(precond_similarities) / len(precond_similarities) if precond_similarities else 0
        avg_effect_similarity = sum(effect_similarities) / len(effect_similarities) if effect_similarities else 0
        
        return {
            "action_coverage_percent": self.action_coverage,
            "matching_actions": self.matching_actions,
            "total_baseline_actions": self.total_baseline_actions,
            "total_comparison_actions": self.total_comparison_actions,
            "missing_action_count": len(self.missing_actions),
            "extra_action_count": len(self.extra_actions),
            "avg_action_similarity": avg_action_similarity,
            "avg_parameter_similarity": avg_param_similarity,
            "avg_precondition_similarity": avg_precond_similarity,
            "avg_effect_similarity": avg_effect_similarity
        }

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
                # Store the original parameter with its type information
                original_param = param.group(0).strip()
                parameters.append(original_param)
        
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
        Normalized string with consistent casing and formatting
    """
    # Convert to lowercase for case-insensitive comparison
    normalized = element.lower()
    
    # Additional normalization can be added here:
    # - Remove extra whitespace
    # - Standardize syntax for common predicates/functions
    # - Handle other variations (could be expanded in the future)
    
    # Preserve the structure but normalize the keywords and identifiers
    normalized = re.sub(r'\bAND\b|\band\b', 'and', normalized)  # normalize 'and' keyword
    normalized = re.sub(r'\bOR\b|\bor\b', 'or', normalized)  # normalize 'or' keyword
    normalized = re.sub(r'\bNOT\b|\bnot\b', 'not', normalized)  # normalize 'not' keyword
    
    return normalized.strip()

def normalize_predicate(predicate: str, abstract_vars: bool = False) -> str:
    """
    Normalize a PDDL predicate for more comprehensive comparison.
    
    Args:
        predicate: The predicate string to normalize
        abstract_vars: Whether to abstract away variable names (replacing with positional markers)
        
    Returns:
        Normalized predicate string with consistent formatting
    """
    # First apply basic normalization (lowercase, etc.)
    normalized = normalize_element(predicate)
    
    # Remove extra spaces between elements inside predicates
    # E.g., "(at  ?x  ?y)" -> "(at ?x ?y)"
    if normalized.startswith('(') and normalized.endswith(')'):
        parts = normalized[1:-1].split()
        if parts:
            predicate_name = parts[0]
            args = parts[1:] if len(parts) > 1 else []
            
            # If abstracting variables, replace variable names with position markers
            if abstract_vars:
                new_args = []
                for i, arg in enumerate(args):
                    if arg.startswith('?'):
                        # Extract type if present
                        type_match = re.match(r'\?[\w-]+(?:\s+-\s+([\w-]+))?', arg)
                        if type_match and type_match.group(1):
                            new_args.append(f"?var{i} - {type_match.group(1)}")
                        else:
                            new_args.append(f"?var{i}")
                    else:
                        new_args.append(arg)
                args = new_args
            
            normalized = f"({predicate_name} {' '.join(args)})"
    
    # Special handling for common predicate patterns
    # e.g., "(not (predicate ...))" formatting
    not_pattern = r'^\(not\s+\((.*?)\)\)$'
    if re.match(not_pattern, normalized):
        inner_pred = re.match(not_pattern, normalized).group(1)
        inner_normalized = normalize_predicate(f"({inner_pred})", abstract_vars)
        normalized = f"(not {inner_normalized})"
    
    return normalized


def normalize_parameter(param: str) -> str:
    """
    Normalize a PDDL parameter for comparison, preserving type information.
    
    Args:
        param: The parameter string to normalize (e.g., "?x - block", "?truck")
        
    Returns:
        Normalized parameter with standardized format
    """
    # Convert to lowercase
    normalized = param.lower()
    
    # Extract variable name and type
    type_match = re.match(r'\?([\w-]+)(?:\s+-\s+([\w-]+))?', normalized)
    if type_match:
        var_name = type_match.group(1)
        var_type = type_match.group(2)
        
        # Keep only the type information for comparison
        if var_type:
            return f"? - {var_type}"
        else:
            return "?"
    
    return normalized


def calculate_similarity(baseline_elements: List[str], comparison_elements: List[str], 
                         element_type: str = "parameter") -> ElementComparison:
    """
    Calculate similarity between two lists of elements, with enhanced case and format insensitivity.
    
    Args:
        baseline_elements: List of elements from the baseline
        comparison_elements: List of elements to compare against the baseline
        element_type: Type of element being compared ('parameter', 'precondition', or 'effect')
        
    Returns:
        ElementComparison object with similarity metrics
    """
    # Apply appropriate normalization based on element type
    if element_type == 'parameter':
        # For parameters, focus on type matching rather than variable names
        normalized_baseline = [normalize_parameter(elem) for elem in baseline_elements]
        normalized_comparison = [normalize_parameter(elem) for elem in comparison_elements]
    elif element_type in ['precondition', 'effect']:
        # For preconditions and effects, use more comprehensive normalization
        normalized_baseline = [normalize_predicate(elem, abstract_vars=True) for elem in baseline_elements]
        normalized_comparison = [normalize_predicate(elem, abstract_vars=True) for elem in comparison_elements]
    else:
        # Default normalization
        normalized_baseline = [normalize_element(elem) for elem in baseline_elements]
        normalized_comparison = [normalize_element(elem) for elem in comparison_elements]
    
    # Create sets for comparison
    baseline_set = set(normalized_baseline)
    comparison_set = set(normalized_comparison)
    
    matching_elements = baseline_set.intersection(comparison_set)
    missing_elements = baseline_set - comparison_set
    extra_elements = comparison_set - baseline_set
    
    if not baseline_elements:
        similarity = 100.0
    else:
        similarity = (len(matching_elements) / len(baseline_elements)) * 100
    
    # Map original elements to their normalized form for better reporting
    baseline_map = {}
    for i, e in enumerate(baseline_elements):
        if element_type == 'parameter':
            normalized = normalize_parameter(e)
        elif element_type in ['precondition', 'effect']:
            normalized = normalize_predicate(e, abstract_vars=True)
        else:
            normalized = normalize_element(e)
        baseline_map[normalized] = e
    
    comparison_map = {}
    for i, e in enumerate(comparison_elements):
        if element_type == 'parameter':
            normalized = normalize_parameter(e)
        elif element_type in ['precondition', 'effect']:
            normalized = normalize_predicate(e, abstract_vars=True)
        else:
            normalized = normalize_element(e)
        comparison_map[normalized] = e
    
    # Get original elements for matches, missing, and extra
    unique_elements = [baseline_map.get(e, e) for e in matching_elements]
    missing_original = [baseline_map.get(e, e) for e in missing_elements]
    extra_original = [comparison_map.get(e, e) for e in extra_elements]
    
    return ElementComparison(
        similarity=similarity,
        matches=len(matching_elements),
        total=len(baseline_elements),
        unique_elements=unique_elements,
        missing_elements=missing_original,
        extra_elements=extra_original
    )

def compare_actions(baseline_actions: List[Dict], comparison_actions: List[Dict], 
                 baseline_file: str = "", comparison_file: str = "") -> ComparisonResults:
    """
    Compare actions between baseline and comparison domain files.
    
    Args:
        baseline_actions: List of action dictionaries from the baseline file
        comparison_actions: List of action dictionaries from the comparison file
        baseline_file: Path to the baseline file (for metadata)
        comparison_file: Path to the comparison file (for metadata)
        
    Returns:
        ComparisonResults object with structured comparison data
    """
    # Create a mapping of action names to actions for easier lookup (case-insensitive)
    baseline_map = {action['name'].lower(): action for action in baseline_actions}
    comparison_map = {action['name'].lower(): action for action in comparison_actions}
    
    # Calculate overall action coverage (case-insensitive)
    baseline_action_names = set(baseline_map.keys())
    comparison_action_names = set(comparison_map.keys())
    matching_action_names = baseline_action_names.intersection(comparison_action_names)
    
    action_coverage = (len(matching_action_names) / len(baseline_action_names)) * 100 if baseline_action_names else 100
    
    # Compare each matching action in detail
    action_details = {}
    for action_name in matching_action_names:
        baseline_action = baseline_map[action_name]
        comparison_action = comparison_map[action_name]
        
        # Use the original action name from baseline for reporting
        original_name = baseline_action['name']
        
        # Compare parameters
        param_comparison = calculate_similarity(
            baseline_action['parameters'],
            comparison_action['parameters'],
            element_type='parameter'
        )
        
        # Compare preconditions
        precond_comparison = calculate_similarity(
            baseline_action['preconditions'],
            comparison_action['preconditions'],
            element_type='precondition'
        )
        
        # Compare effects
        effect_comparison = calculate_similarity(
            baseline_action['effects'],
            comparison_action['effects'],
            element_type='effect'
        )
        
        # Calculate overall action similarity
        total_elements = len(baseline_action['parameters']) + len(baseline_action['preconditions']) + len(baseline_action['effects'])
        total_matches = param_comparison.matches + precond_comparison.matches + effect_comparison.matches
        
        action_similarity = (total_matches / total_elements) * 100 if total_elements else 100
        
        action_details[original_name] = ActionComparison(
            overall_similarity=action_similarity,
            parameters=param_comparison,
            preconditions=precond_comparison,
            effects=effect_comparison,
            baseline_action=baseline_action,
            comparison_action=comparison_action
        )
    
    # Calculate missing and extra actions (preserving original case)
    missing_action_keys = baseline_action_names.difference(comparison_action_names)
    extra_action_keys = comparison_action_names.difference(baseline_action_names)
    
    # Get original cased names for missing actions
    missing_actions = []
    for action_key in missing_action_keys:
        missing_actions.append(baseline_map[action_key]['name'])
    
    # Get original cased names for extra actions
    extra_actions = []
    for action_key in extra_action_keys:
        extra_actions.append(comparison_map[action_key]['name'])
    
    return ComparisonResults(
        action_coverage=action_coverage,
        matching_actions=len(matching_action_names),
        total_baseline_actions=len(baseline_action_names),
        total_comparison_actions=len(comparison_actions),
        missing_actions=missing_actions,
        extra_actions=extra_actions,
        action_details=action_details,
        baseline_file=os.path.basename(baseline_file),
        comparison_file=os.path.basename(comparison_file)
    )

def generate_report(comparison_results: ComparisonResults) -> str:
    """
    Generate a readable report from the comparison results.
    
    Args:
        comparison_results: ComparisonResults object with structured comparison data
        
    Returns:
        Formatted report string
    """
    report = []
    report.append(f"Action Comparison Report")
    report.append(f"=======================")
    report.append(f"Baseline file: {comparison_results.baseline_file}")
    report.append(f"Comparison file: {comparison_results.comparison_file}")
    report.append(f"Generated at: {comparison_results.timestamp}")
    report.append(f"")
    
    # Overall statistics
    report.append(f"Overall Statistics:")
    report.append(f"------------------")
    report.append(f"Action coverage: {comparison_results.action_coverage:.2f}% ({comparison_results.matching_actions}/{comparison_results.total_baseline_actions})")
    
    if comparison_results.missing_actions:
        report.append(f"Missing actions: {', '.join(comparison_results.missing_actions)}")
    
    if comparison_results.extra_actions:
        report.append(f"Extra actions: {', '.join(comparison_results.extra_actions)}")
    
    # Get summary metrics
    summary = comparison_results.get_summary()
    report.append(f"")
    report.append(f"Average metrics:")
    report.append(f"  Action similarity: {summary['avg_action_similarity']:.2f}%")
    report.append(f"  Parameter similarity: {summary['avg_parameter_similarity']:.2f}%")
    report.append(f"  Precondition similarity: {summary['avg_precondition_similarity']:.2f}%")
    report.append(f"  Effect similarity: {summary['avg_effect_similarity']:.2f}%")
    
    report.append(f"")
    
    # Action details
    report.append(f"Action Details:")
    report.append(f"--------------")
    
    for action_name, details in comparison_results.action_details.items():
        report.append(f"Action: {action_name}")
        report.append(f"  Overall similarity: {details.overall_similarity:.2f}%")
        
        report.append(f"  Parameters: {details.parameters.similarity:.2f}% ({details.parameters.matches}/{details.parameters.total})")
        if details.parameters.missing_elements:
            report.append(f"    Missing parameters: {', '.join(details.parameters.missing_elements)}")
        if details.parameters.extra_elements:
            report.append(f"    Extra parameters: {', '.join(details.parameters.extra_elements)}")
            
        report.append(f"  Preconditions: {details.preconditions.similarity:.2f}% ({details.preconditions.matches}/{details.preconditions.total})")
        if details.preconditions.missing_elements:
            missing_count = len(details.preconditions.missing_elements)
            if missing_count <= 3:
                report.append(f"    Missing preconditions: {', '.join(details.preconditions.missing_elements)}")
            else:
                report.append(f"    Missing preconditions: {missing_count} preconditions")
                
        report.append(f"  Effects: {details.effects.similarity:.2f}% ({details.effects.matches}/{details.effects.total})")
        if details.effects.missing_elements:
            missing_count = len(details.effects.missing_elements)
            if missing_count <= 3:
                report.append(f"    Missing effects: {', '.join(details.effects.missing_elements)}")
            else:
                report.append(f"    Missing effects: {missing_count} effects")
        
        report.append(f"")
    
    return "\n".join(report)

def main():
    parser = argparse.ArgumentParser(description='Compare actions between two PDDL domain files')
    parser.add_argument('baseline_file', help='Path to the baseline PDDL domain file')
    parser.add_argument('comparison_file', help='Path to the comparison PDDL domain file')
    parser.add_argument('--output', '-o', help='Output file for the report (default: stdout)')
    parser.add_argument('--format', '-f', choices=['json', 'text'], default='text',
                       help='Output format (json or text, default: text)')
    parser.add_argument('--summary', '-s', action='store_true',
                       help='Include only summary metrics in JSON output')
    
    args = parser.parse_args()
    
    # Extract actions from both files
    baseline_actions = extract_actions(args.baseline_file)
    comparison_actions = extract_actions(args.comparison_file)
    
    # Compare actions
    comparison_results = compare_actions(
        baseline_actions, 
        comparison_actions,
        args.baseline_file,
        args.comparison_file
    )
    
    # Generate output based on format choice
    if args.format == 'json':
        if args.summary:
            output = json.dumps(comparison_results.get_summary(), indent=2)
        else:
            output = comparison_results.to_json()
    else:  # text format
        output = generate_report(comparison_results)
    
    # Output results
    if args.output:
        with open(args.output, 'w') as f:
            f.write(output)
        print(f"Results written to {args.output}")
    else:
        print(output)
        
    # Return structured data for programmatic use
    return comparison_results

# Function to make comparing actions easier from Python code
def compare_pddl_files(baseline_file: str, comparison_file: str, 
                     output_file: str = None, output_format: str = 'json',
                     summary_only: bool = False) -> ComparisonResults:
    """
    Compare actions between two PDDL domain files and return structured results.
    
    Args:
        baseline_file: Path to the baseline PDDL domain file
        comparison_file: Path to the comparison PDDL domain file
        output_file: Optional path to save the output
        output_format: Format for saved output ('json' or 'text')
        summary_only: Whether to only include summary metrics in JSON output
        
    Returns:
        ComparisonResults object with structured comparison data
    """
    # Extract actions from both files
    baseline_actions = extract_actions(baseline_file)
    comparison_actions = extract_actions(comparison_file)
    
    # Compare actions
    results = compare_actions(
        baseline_actions, 
        comparison_actions,
        baseline_file,
        comparison_file
    )
    
    # Save output if requested
    if output_file:
        if output_format == 'json':
            if summary_only:
                with open(output_file, 'w') as f:
                    json.dump(results.get_summary(), f, indent=2)
            else:
                results.save_json(output_file)
        else:  # text format
            with open(output_file, 'w') as f:
                f.write(generate_report(results))
    
    return results

if __name__ == "__main__":
    main()