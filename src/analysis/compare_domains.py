# pddl_comparison_v2.py
import argparse
import json
import math
import sys
from typing import Set, Any, Optional

# Assume the 'pddl' library provided in file.txt is accessible
# Add the directory containing the 'pddl' folder to sys.path if necessary
# e.g., sys.path.append('/path/to/parent/of/pddl')
try:
    from pddl.parser.domain import DomainParser
    from pddl.action import Action
    from pddl.logic.base import Formula, And, Or, Not, Imply, ForallCondition, ExistsCondition, Atomic
    from pddl.logic.predicates import Predicate, EqualTo, DerivedPredicate
    from pddl.logic.effects import When, Forall as ForallEffect, OneOf
    from pddl.logic.terms import Variable
    from pddl.logic.functions import FunctionExpression # Import base type for functions too
except ImportError as e:
    print(f"Error importing the pddl library: {e}")
    print("Please ensure the 'pddl' directory is in your Python path.")
    sys.exit(1)

def sorensen_dice(set1: Set[Any], set2: Set[Any]) -> float:
    """
    Calculates the Sørensen-Dice coefficient between two sets.
    Returns 1.0 if both sets are empty.
    """
    if not set1 and not set2:
        return 1.0
    intersection_size = len(set1.intersection(set2))
    sets_size_sum = len(set1) + len(set2)
    if sets_size_sum == 0:
        return 1.0 # Should be covered by the first check, but for safety
    return (2.0 * intersection_size) / sets_size_sum

def get_parameters_set(action: Action) -> Set[Any]:
    """
    Extracts a set representation of action parameters.
    Each element is a tuple: (parameter_name, frozenset(type_tags))
    """
    param_set = set()
    for param in action.parameters:
        # Using str representation of type_tags for simplicity in comparison
        param_set.add((param.name, frozenset(map(str, param.type_tags))))
    return param_set

def _collect_atomic_formulas(formula: Optional[Formula]) -> Set[str]:
    """
    Recursively collects LOWERCASE string representations of atomic formulas
    (Predicates, EqualTo) within a Formula object. Returns a set of strings.
    Handles basic logical connectives and quantifiers.
    Note: This is a simplified approach. Effects like Assign, Increase etc. are ignored.
    """
    atoms = set()
    if formula is None:
        return atoms

    # Handle Atomic formulas directly - CONVERT TO LOWERCASE
    if isinstance(formula, (Predicate, EqualTo, FunctionExpression)):
        atoms.add(str(formula).lower()) # Convert atom string to lowercase
        return atoms
    elif isinstance(formula, Atomic):
         atoms.add(str(formula).lower()) # Convert atom string to lowercase
         return atoms


    # Recursive cases for logical connectives
    if isinstance(formula, Not):
        # Collect atoms from the argument (they will be lowercased by recursive call)
        atoms.update(_collect_atomic_formulas(formula.argument))
    elif isinstance(formula, (And, Or, Imply, OneOf)):
         for operand in formula.operands:
            # Collect atoms from operands (they will be lowercased by recursive call)
            atoms.update(_collect_atomic_formulas(operand))
    elif isinstance(formula, (ForallCondition, ExistsCondition)):
        # Quantifier prefix remains case-sensitive (as it includes variable names/types)
        quantifier_prefix = f"{formula.SYMBOL} ({' '.join(map(str, sorted(formula.variables)))})"
        # Collect atoms from condition (they will be lowercased by recursive call)
        condition_atoms_lower = _collect_atomic_formulas(formula.condition)
        # Combine prefix with already-lowercased atoms
        for atom_str_lower in condition_atoms_lower:
             # Add combined string - NOTE: This representation might still be simple
             atoms.add(f"{quantifier_prefix} {atom_str_lower}")
    elif isinstance(formula, When): # Effect specific
        # Collect atoms (they will be lowercased by recursive call)
        atoms.update(_collect_atomic_formulas(formula.condition))
        atoms.update(_collect_atomic_formulas(formula.effect)) # Assuming effect is a Formula
    elif isinstance(formula, ForallEffect): # Effect specific
         # Quantifier prefix remains case-sensitive
         quantifier_prefix = f"{formula.SYMBOL} ({' '.join(map(str, sorted(formula.variables)))})"
         # Collect atoms (they will be lowercased by recursive call)
         effect_atoms_lower = _collect_atomic_formulas(formula.effect) # Assuming effect is a Formula
         # Combine prefix with already-lowercased atoms
         for atom_str_lower in effect_atoms_lower:
             # Add combined string - NOTE: This representation might still be simple
             atoms.add(f"{quantifier_prefix} {atom_str_lower}")

    # Fallback for unhandled types: add their string representation LOWERCASED
    if not atoms and formula is not None:
         # Check if it's not already handled to avoid duplicates if logic above fails
         # This check might be redundant depending on how comprehensive the above cases are
         temp_str_lower = str(formula).lower()
         is_already_added = False
         if isinstance(formula, (Predicate, EqualTo, FunctionExpression, Atomic)):
              if temp_str_lower in atoms: is_already_added = True

         if not is_already_added:
              atoms.add(temp_str_lower) # Convert fallback string to lowercase


    return atoms


def get_preconditions_set(action: Action) -> Set[str]:
    """
    Extracts a set representation of action preconditions based on atomic formulas.
    """
    return _collect_atomic_formulas(action.precondition)

def get_effects_set(action: Action) -> Set[str]:
    """
    Extracts a set representation of action effects based on atomic formulas.
    Note: Ignores numeric effects like 'increase', 'assign'.
    """
    return _collect_atomic_formulas(action.effect)


def compare_pddl_domains(domain_file1: str, domain_file2: str) -> dict:
    """
    Compares actions between two PDDL domain files and calculates similarity.

    Args:
        domain_file1: Path to the first PDDL domain file.
        domain_file2: Path to the second PDDL domain file.

    Returns:
        A dictionary containing comparison results for each matching action pair.
        Format: {action_name: {"similarity_percentage": float, "files": [file1, file2]}}
    """
    parser = DomainParser()
    results = {}

    print(f"Parsing domain file: {domain_file1}")
    try:
        with open(domain_file1, "r") as f:
            domain1_text = f.read()
        domain1 = parser(domain1_text)
    except Exception as e:
        print(f"Error parsing {domain_file1}: {e}")
        return {"error": f"Could not parse {domain_file1}"}

    print(f"Parsing domain file: {domain_file2}")
    try:
         with open(domain_file2, "r") as f:
             domain2_text = f.read()
         domain2 = parser(domain2_text)
    except Exception as e:
        print(f"Error parsing {domain_file2}: {e}")
        return {"error": f"Could not parse {domain_file2}"}

    # --- Action Identification & Matching ---
    actions1 = {action.name.lower(): action for action in domain1.actions}
    actions2 = {action.name.lower(): action for action in domain2.actions}

    common_action_names = set(actions1.keys()).intersection(set(actions2.keys()))
    print(f"Found {len(common_action_names)} common action names (case-insensitive).")

    # --- Component Comparison & Similarity Measurement ---
    for name in sorted(list(common_action_names)):
        action1 = actions1[name]
        action2 = actions2[name]

        # Parameters
        params_set1 = get_parameters_set(action1)
        params_set2 = get_parameters_set(action2)
        param_similarity = sorensen_dice(params_set1, params_set2)

        # Preconditions
        precond_set1 = get_preconditions_set(action1)
        precond_set2 = get_preconditions_set(action2)
        precond_similarity = sorensen_dice(precond_set1, precond_set2)

        # Effects
        effect_set1 = get_effects_set(action1)
        effect_set2 = get_effects_set(action2)
        effect_similarity = sorensen_dice(effect_set1, effect_set2)

        # Overall Similarity (Arithmetic Mean)
        overall_similarity = (param_similarity + precond_similarity + effect_similarity) / 3.0
        similarity_percentage = overall_similarity * 100.0

        # Store results - use original action names for clarity
        original_name1 = action1.name
        original_name2 = action2.name
        action_key = f"{original_name1} <-> {original_name2}" # Key reflects both potentially cased names

        results[action_key] = {
            "similarity_percentage": round(similarity_percentage, 2),
            "component_scores": {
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
        description="Compare actions between two PDDL domain files based on structure similarity."
    )
    arg_parser.add_argument("domain_file1", help="Path to the first PDDL domain file.")
    arg_parser.add_argument("domain_file2", help="Path to the second PDDL domain file.")
    arg_parser.add_argument(
        "-o", "--output", help="Optional path to save the results in JSON format.", default=None
    )

    args = arg_parser.parse_args()

    comparison_results = compare_pddl_domains(args.domain_file1, args.domain_file2)

    # --- Output Generation ---
    output_json = json.dumps(comparison_results, indent=4)

    if args.output:
        try:
            with open(args.output, 'w') as f:
                f.write(output_json)
            print(f"\nComparison results saved to {args.output}")
        except IOError as e:
            print(f"\nError saving results to {args.output}: {e}")
            print("\nComparison Results (JSON):")
            print(output_json)
    else:
        print("\nComparison Results (JSON):")
        print(output_json)

    # Add the disclaimer mentioned in the TODO
    print("\nNote: This similarity metric provides a structural overview.")
    print("Small differences in scores might not be conclusive due to the simplified set representation used,")
    print("especially for complex preconditions and effects (numeric effects are currently ignored in comparison).")
    print("Case is now ignored when comparing predicate/function names within preconditions/effects.")