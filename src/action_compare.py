import re
from typing import Dict, List, Tuple, Set, Optional, Union, Any, NamedTuple
import os
import math

class ActionComponent(NamedTuple):
    """Represents a component of a PDDL action (parameters, precondition, effect)"""
    parameters: List[Tuple[str, str]]  # List of (variable, type) tuples
    preconditions: List[str]  # List of precondition expressions
    effects: List[str]  # List of effect expressions

class ActionDetails:
    """Detailed representation of a PDDL action"""
    def __init__(self, name: str, components: ActionComponent):
        self.name = name
        self.parameters = components.parameters
        self.preconditions = components.preconditions
        self.effects = components.effects
    
    def __str__(self) -> str:
        param_str = ", ".join([f"{var}: {typ}" for var, typ in self.parameters])
        return f"Action: {self.name}\nParameters: [{param_str}]\nPreconditions: {len(self.preconditions)}\nEffects: {len(self.effects)}"

def extract_actions(domain_content: str) -> Dict[str, ActionDetails]:
    """
    Extract detailed action information from a PDDL domain file content
    
    Args:
        domain_content: String content of a PDDL domain file
        
    Returns:
        Dictionary mapping action names to ActionDetails objects
    """
    actions = {}
    
    # Find all action blocks
    action_blocks = re.finditer(r'\(:action\s+(\w+(?:-\w+)*)([\s\S]+?)(?=\(:action|\)$|$)', domain_content)
    
    for match in action_blocks:
        action_name = match.group(1).strip()
        action_body = match.group(2).strip()
        
        # Extract parameters
        params_match = re.search(r':parameters\s*\((.*?)\)', action_body, re.DOTALL)
        parameters = []
        if params_match:
            params_text = params_match.group(1).strip()
            # Handle typed parameters
            typed_params = re.finditer(r'\?(\w+)(?:\s+-\s+(\w+))?', params_text)
            for param_match in typed_params:
                var_name = f"?{param_match.group(1)}"
                var_type = param_match.group(2) if param_match.group(2) else "object"
                parameters.append((var_name, var_type))
        
        # Extract preconditions
        precond_match = re.search(r':precondition\s*\((.*?)\)', action_body, re.DOTALL)
        preconditions = []
        if precond_match:
            precond_text = precond_match.group(1).strip()
            # Simple extraction of expressions - this is a simplification
            # For a more robust solution, you'd need to parse nested expressions
            if precond_text.startswith('and'):
                precond_text = precond_text[3:].strip()
                # Extract individual preconditions, handling nested parentheses
                preconditions = _extract_expressions(precond_text)
            else:
                preconditions = [precond_text]
        
        # Extract effects
        effect_match = re.search(r':effect\s*\((.*?)\)', action_body, re.DOTALL)
        effects = []
        if effect_match:
            effect_text = effect_match.group(1).strip()
            # Simple extraction of expressions
            if effect_text.startswith('and'):
                effect_text = effect_text[3:].strip()
                effects = _extract_expressions(effect_text)
            else:
                effects = [effect_text]
        
        component = ActionComponent(parameters, preconditions, effects)
        actions[action_name] = ActionDetails(action_name, component)
    
    return actions

def _extract_expressions(text: str) -> List[str]:
    """
    Extract expressions from a parenthesized text, handling nested parentheses
    
    Args:
        text: Text containing parenthesized expressions
        
    Returns:
        List of extracted expressions
    """
    expressions = []
    parenthesis_count = 0
    current_expr = ""
    
    for char in text:
        if char == '(':
            parenthesis_count += 1
            current_expr += char
        elif char == ')':
            parenthesis_count -= 1
            current_expr += char
            if parenthesis_count == 0 and current_expr:
                expressions.append(current_expr.strip())
                current_expr = ""
        else:
            current_expr += char
    
    return [expr for expr in expressions if expr]

def compare_actions(main_file: str, compare_file: str) -> Dict[str, Any]:
    """
    Compare actions between two PDDL domain files
    
    Args:
        main_file: Path to the main PDDL domain file (baseline)
        compare_file: Path to the PDDL domain file to compare
        
    Returns:
        Dictionary with comparison results
    """
    # Read file contents
    with open(main_file, 'r') as f:
        main_content = f.read()
    
    with open(compare_file, 'r') as f:
        compare_content = f.read()
    
    # Extract actions from both files
    main_actions = extract_actions(main_content)
    compare_actions = extract_actions(compare_content)
    
    # Metrics for overall comparison
    action_count_similarity = min(len(main_actions), len(compare_actions)) / max(len(main_actions), len(compare_actions))
    
    # Action by action comparison with optimal matching
    # First, calculate similarity for all pairs
    similarity_matrix = {}
    for main_name, main_action in main_actions.items():
        similarity_matrix[main_name] = {}
        for compare_name, compare_action in compare_actions.items():
            param_similarity = _compare_parameters(main_action.parameters, compare_action.parameters)
            precond_similarity = _compare_expressions(main_action.preconditions, compare_action.preconditions)
            effect_similarity = _compare_expressions(main_action.effects, compare_action.effects)
            
            # Weighted average score
            overall_similarity = (
                0.2 * param_similarity + 
                0.4 * precond_similarity + 
                0.4 * effect_similarity
            )
            
            similarity_matrix[main_name][compare_name] = overall_similarity
    
    # Greedy matching algorithm - always pick the highest similarity pair
    matched_compare_actions = set()
    action_comparisons = {}
    
    # Sort actions by their best match score (highest first)
    action_matches = []
    for main_name in main_actions:
        best_score = 0
        best_match = None
        for compare_name, score in similarity_matrix[main_name].items():
            if score > best_score:
                best_score = score
                best_match = compare_name
        action_matches.append((main_name, best_match, best_score))
    
    # Sort by score descending
    action_matches.sort(key=lambda x: x[2], reverse=True)
    
    # Assign matches greedily
    for main_name, compare_name, score in action_matches:
        if compare_name is None or compare_name in matched_compare_actions:
            # Find next best match that's not already matched
            next_best = None
            next_score = 0
            for c_name, s in similarity_matrix[main_name].items():
                if c_name not in matched_compare_actions and s > next_score:
                    next_best = c_name
                    next_score = s
            
            if next_best is not None:
                compare_name = next_best
                score = next_score
            else:
                compare_name = None
                score = 0
        
        if compare_name is not None:
            matched_compare_actions.add(compare_name)
        
        # Now create the comparison entry
        main_action = main_actions[main_name]
        compare_action = compare_actions.get(compare_name) if compare_name else None
        
        action_comparisons[main_name] = {
            "matched_action": compare_name,
            "similarity_score": score,
            "parameter_count_match": _compare_list_length(
                main_action.parameters, 
                compare_action.parameters if compare_action else []
            ),
            "precondition_count_match": _compare_list_length(
                main_action.preconditions, 
                compare_action.preconditions if compare_action else []
            ),
            "effect_count_match": _compare_list_length(
                main_action.effects, 
                compare_action.effects if compare_action else []
            )
        }
    
    # Calculate unmatched actions in compare file
    matched_actions = {
        comp["matched_action"] for comp in action_comparisons.values() 
        if comp["matched_action"] is not None
    }
    unmatched_compare_actions = [
        action for action in compare_actions.keys() 
        if action not in matched_actions
    ]
    
    # Calculate overall similarity score
    action_similarities = [comp["similarity_score"] for comp in action_comparisons.values()]
    avg_action_similarity = sum(action_similarities) / len(action_similarities) if action_similarities else 0
    
    # Overall score is weighted average of different metrics
    overall_score = (
        0.3 * action_count_similarity + 
        0.7 * avg_action_similarity
    )
    
    return {
        "overall_similarity_score": overall_score,
        "action_count_similarity": action_count_similarity,
        "avg_action_similarity": avg_action_similarity,
        "main_action_count": len(main_actions),
        "compare_action_count": len(compare_actions),
        "unmatched_compare_actions": list(unmatched_compare_actions),
        "action_comparisons": action_comparisons
    }

# Removed _find_best_match function as it's no longer used

def _compare_list_length(list1: List, list2: List) -> float:
    """
    Compare the lengths of two lists, returning a similarity score
    
    Args:
        list1: First list
        list2: Second list
        
    Returns:
        Similarity score between 0 and 1
    """
    if len(list1) == 0 and len(list2) == 0:
        return 1.0
    return min(len(list1), len(list2)) / max(len(list1), len(list2))

def _compare_parameters(params1: List[Tuple[str, str]], params2: List[Tuple[str, str]]) -> float:
    """
    Compare action parameters, considering both count and types
    
    Args:
        params1: Parameters from first action
        params2: Parameters from second action
        
    Returns:
        Similarity score between 0 and 1
    """
    # Compare counts
    count_similarity = _compare_list_length(params1, params2)
    
    # Compare types (ignoring variable names)
    types1 = sorted([typ for _, typ in params1])
    types2 = sorted([typ for _, typ in params2])
    
    type_similarity = 0.0
    if types1 and types2:
        # Count common types
        common_types = set(types1) & set(types2)
        type_similarity = len(common_types) / max(len(types1), len(types2))
    
    return 0.5 * count_similarity + 0.5 * type_similarity

def _compare_expressions(expr1: List[str], expr2: List[str]) -> float:
    """
    Compare two lists of expressions for similarity
    
    Args:
        expr1: First list of expressions
        expr2: Second list of expressions
        
    Returns:
        Similarity score between 0 and 1
    """
    # Compare counts
    count_similarity = _compare_list_length(expr1, expr2)
    
    # Simple text-based comparison of expressions
    # This is a simplification; a more robust approach would parse expression structure
    if not expr1 or not expr2:
        return count_similarity
    
    # Normalize expressions for better comparison
    norm_expr1 = [_normalize_expression(e) for e in expr1]
    norm_expr2 = [_normalize_expression(e) for e in expr2]
    
    # Count overlap
    matches = 0
    for e1 in norm_expr1:
        for e2 in norm_expr2:
            if e1 == e2:
                matches += 1
                break
    
    content_similarity = matches / max(len(expr1), len(expr2))
    
    return 0.4 * count_similarity + 0.6 * content_similarity

def _normalize_expression(expr: str) -> str:
    """
    Normalize an expression for better comparison by removing variable names
    
    Args:
        expr: Expression to normalize
        
    Returns:
        Normalized expression
    """
    # Replace variables with placeholder
    normalized = re.sub(r'\?\w+', '?VAR', expr)
    return normalized

def format_comparison_results(results: Dict[str, Any]) -> str:
    """
    Format comparison results as a human-readable string
    
    Args:
        results: Comparison results dictionary
        
    Returns:
        Formatted string with comparison results
    """
    output = [
        "PDDL Action Comparison Results",
        "=============================="
    ]
    
    # Overall scores
    output.append(f"Overall Similarity Score: {results['overall_similarity_score']:.2f}")
    output.append(f"Action Count Similarity: {results['action_count_similarity']:.2f}")
    output.append(f"Average Action Similarity: {results['avg_action_similarity']:.2f}")
    output.append(f"Main File Actions: {results['main_action_count']}")
    output.append(f"Compare File Actions: {results['compare_action_count']}")
    
    # Unmatched actions in compare file
    if results['unmatched_compare_actions']:
        output.append("\nUnmatched Actions in Compare File:")
        for action in results['unmatched_compare_actions']:
            output.append(f"  - {action}")
    
    # Action by action comparison
    output.append("\nAction Comparisons:")
    for action, comparison in results['action_comparisons'].items():
        matched = comparison['matched_action'] if comparison['matched_action'] else "No match"
        output.append(f"\n  {action} → {matched} (Score: {comparison['similarity_score']:.2f})")
        output.append(f"    Parameter Match: {comparison['parameter_count_match']:.2f}")
        output.append(f"    Precondition Match: {comparison['precondition_count_match']:.2f}")
        output.append(f"    Effect Match: {comparison['effect_count_match']:.2f}")
    
    return "\n".join(output)

if __name__ == "__main__":
    # Example usage
    import sys
    
    if len(sys.argv) != 3:
        print("Usage: python action_compare.py <main_domain_file> <compare_domain_file>")
        sys.exit(1)
    
    main_file = sys.argv[1]
    compare_file = sys.argv[2]
    
    try:
        results = compare_actions(main_file, compare_file)
        print(format_comparison_results(results))
    except Exception as e:
        print(f"Error: {e}")
        sys.exit(1)