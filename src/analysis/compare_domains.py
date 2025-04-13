import sys
import argparse
import json
from typing import Set, FrozenSet, Optional, Type, Dict, List
from collections import defaultdict
from pddl import parse_domain
# Assuming these classes exist based on previous context and typical pddl lib structure
# You might need to adjust the Action import based on the library's structure
try:
    from pddl.action import Action
except ImportError:
    print("Warning: Could not import Action from pddl.action. Assuming actions are iterable from domain.actions.", file=sys.stderr)
    Action = object # Use a placeholder base class if import fails

from pddl.logic.base import Formula, And, Or, Not, Atomic, QuantifiedCondition # Import other types if needed
from pddl.logic.terms import Variable

# --- Helper Functions (Keep from previous version) ---

def extract_constituent_formulas(formula: Optional[Formula]) -> FrozenSet[Formula]:
    """
    Recursively extracts constituent formulas from a Formula object.
    It unpacks 'And' formulas into their operands but treats other types
    (Atomic, Not, Or, Forall, etc.) as single, opaque units.
    Relies on the Formula objects having correct __eq__ and __hash__.
    """
    if formula is None:
        return frozenset()
    if isinstance(formula, And):
        parts: Set[Formula] = set()
        if not formula.operands:
             return frozenset()
        for operand in formula.operands:
            parts.update(extract_constituent_formulas(operand))
        return frozenset(parts)
    elif isinstance(formula, Atomic):
         return frozenset({formula})
    elif isinstance(formula, Not) and isinstance(formula.argument, Atomic):
         return frozenset({formula})
    else:
        return frozenset({formula})


def calculate_set_similarity(set1: FrozenSet, set2: FrozenSet) -> float:
    """
    Calculates similarity between two sets using the Sørensen–Dice coefficient.
    Returns a score between 0.0 and 1.0.
    """
    if not isinstance(set1, frozenset) or not isinstance(set2, frozenset):
         return 0.0
    intersection_len = len(set1.intersection(set2))
    set1_len = len(set1)
    set2_len = len(set2)
    if set1_len == 0 and set2_len == 0:
        return 1.0
    if set1_len == 0 or set2_len == 0:
        return 0.0
    denominator = (set1_len + set2_len)
    if denominator == 0:
         return 1.0
    return (2.0 * intersection_len) / denominator

def compare_actions(action1: Action, action2: Action) -> float:
    """
    Compares two PDDL actions based on parameters, preconditions, and effects.
    Returns a similarity score between 0.0 and 100.0.
    """
    ActionType = type(action1) if 'Action' not in globals() or Action is object else Action
    if not isinstance(action1, ActionType) or not isinstance(action2, ActionType):
         if not (hasattr(action1, 'parameters') and hasattr(action2, 'parameters')):
              return 0.0

    # Compare Parameters
    try:
        params1 = frozenset(getattr(action1, 'parameters', []))
        params2 = frozenset(getattr(action2, 'parameters', []))
        param_score = calculate_set_similarity(params1, params2)
    except Exception: param_score = 0.0

    # Compare Preconditions
    try:
        precond1_parts = extract_constituent_formulas(getattr(action1, 'precondition', None))
        precond2_parts = extract_constituent_formulas(getattr(action2, 'precondition', None))
        precond_score = calculate_set_similarity(precond1_parts, precond2_parts)
    except Exception: precond_score = 0.0

    # Compare Effects
    try:
        effect1_parts = extract_constituent_formulas(getattr(action1, 'effect', None))
        effect2_parts = extract_constituent_formulas(getattr(action2, 'effect', None))
        effect_score = calculate_set_similarity(effect1_parts, effect2_parts)
    except Exception: effect_score = 0.0

    # Calculate average score
    total_score = (param_score + precond_score + effect_score) / 3.0
    if not (0.0 <= total_score <= 1.0):
         total_score = max(0.0, min(1.0, total_score)) if isinstance(total_score, (int, float)) else 0.0
    return total_score * 100.0

# --- Core Logic Function (Refactored) ---

def perform_comparison(domain_filepath1: str, domain_filepath2: str) -> list[dict]:
    """
    Loads two PDDL domain files and compares actions with matching names
    (case-insensitive), returning the results as a list of dictionaries.

    Args:
        domain_filepath1: Path to the first PDDL domain file.
        domain_filepath2: Path to the second PDDL domain file.

    Returns:
        A list of dictionaries, where each dictionary contains details
        of a comparison between two actions with matching names.
        Returns an empty list if errors occur or no matches are found.
    """
    results = []
    print(f"Loading domain 1: {domain_filepath1}")
    try:
        domain1 = parse_domain(domain_filepath1)
    except Exception as e:
        print(f"Error parsing domain 1: {e}", file=sys.stderr)
        return results

    print(f"Loading domain 2: {domain_filepath2}")
    try:
        domain2 = parse_domain(domain_filepath2)
    except Exception as e:
        print(f"Error parsing domain 2: {e}", file=sys.stderr)
        return results

    actions1 = list(getattr(domain1, 'actions', []))
    actions2 = list(getattr(domain2, 'actions', []))

    if not actions1 or not actions2:
        print("One or both domains have no actions to compare.", file=sys.stderr)
        return results

    # Create a map from lower-case name to list of actions for domain 1
    actions1_map: Dict[str, List[Action]] = defaultdict(list)
    for action1 in actions1:
        action1_name = getattr(action1, 'name', None)
        if action1_name:
            actions1_map[action1_name.lower()].append(action1)

    print("\nComparing actions with the same name (case-insensitive):")
    processed_d2_names = set()

    for action2 in actions2:
        action2_name = getattr(action2, 'name', None)
        if not action2_name: continue

        name2_lower = action2_name.lower()
        if name2_lower in processed_d2_names: continue
        processed_d2_names.add(name2_lower)

        if name2_lower in actions1_map:
            matching_actions1 = actions1_map[name2_lower]
            print(f"Found potential match(es) for name '{name2_lower}'...")
            for action1 in matching_actions1:
                 action1_name = getattr(action1, 'name', 'UNKNOWN_ACTION_1')
                 try:
                     similarity = compare_actions(action1, action2)
                     print(f"  - Compared '{action1_name}' vs '{action2_name}': {similarity:.2f}%")
                     comparison_data = {
                         "action_name_domain1": action1_name,
                         "action_name_domain2": action2_name,
                         "similarity_percent": round(similarity, 2),
                         "domain1_file": domain_filepath1, # Store context
                         "domain2_file": domain_filepath2
                     }
                     results.append(comparison_data)
                 except Exception as e:
                     print(f"  Error comparing '{action1_name}' vs '{action2_name}': {e}", file=sys.stderr)

    if not results:
         print("No actions with matching names found or compared successfully.")

    print("Comparison finished.")
    return results

def save_results_to_json(results: list[dict], output_filepath: str):
    """
    Saves the comparison results list to a JSON file.

    Args:
        results: The list of comparison result dictionaries.
        output_filepath: The path where the JSON file will be saved.
    """
    print(f"Saving results to {output_filepath}...")
    try:
        with open(output_filepath, 'w') as f:
            json.dump(results, f, indent=4)
        print("Results saved successfully.")
    except IOError as e:
        print(f"Error saving results to JSON: {e}", file=sys.stderr)
    except TypeError as e:
         print(f"Error serializing results to JSON (check data types): {e}", file=sys.stderr)
