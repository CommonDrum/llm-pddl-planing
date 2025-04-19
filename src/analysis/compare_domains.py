import sys
import os
from typing import Dict, Set, Tuple, Optional, List, Any

# Attempt to import the pddl library
try:
    # Assuming Domain type is available after parsing
    from pddl.parser.domain import parse_domain
    from pddl.logic.base import And, Or, Not, Atomic, Formula
    from pddl.logic.predicates import Predicate
    from pddl.logic.effects import When, Forall
    from pddl.action import Action
    # Define a type alias for the Domain object if possible, otherwise use Any
    # Actual type depends on the library's structure, often it's just 'Domain'
    try:
        from pddl.domain import Domain # Common location
    except ImportError:
        Domain = Any # Fallback type

except ImportError:
    # Raising the error instead of printing, as requested
    raise ImportError("The 'pddl' library is required but not found. Please install it (e.g., pip install pddl-lib)")

def load_pddl_domain(filepath: str) -> Optional[Domain]:
    """Loads and parses a PDDL domain file silently."""
    if not os.path.exists(filepath):
        # No print statement, return None or raise error
        return None # Or raise FileNotFoundError(f"File not found: {filepath}")
    try:
        with open(filepath, "r") as f:
            domain_str = f.read()
        domain = parse_domain(domain_str)
        return domain
    except Exception as e:
        # No print statement, return None or raise error
        # Consider logging if this were a larger application
        # raise ValueError(f"Error parsing PDDL file {filepath}: {e}") from e
        return None


def extract_atomic_effects(formula: Optional[Formula]) -> Set[Tuple[str, Tuple[str, ...], bool]]:
    """
    Extracts all atomic effects (positive and negative predicates)
    from a formula, traversing through And, When, and Forall.
    Returns a set of tuples: (predicate_name, argument_names, is_positive).
    Based on the examples in decomposing_actions.md.
    """
    effects: Set[Tuple[str, Tuple[str, ...], bool]] = set()

    def visit(f: Optional[Formula], is_positive: bool = True):
        if f is None:
            return

        if isinstance(f, Predicate):
            # Store effect as (name, arguments, is_positive)
            effects.add((f.name, tuple(str(term) for term in f.terms), is_positive))
        elif isinstance(f, Not):
            # Visit the negated part, flipping the positivity
            visit(f.argument, not is_positive)
        elif isinstance(f, And):
            # Visit all operands in the conjunction
            for operand in f.operands:
                visit(operand, is_positive)
        elif isinstance(f, When):
            # Visit the effect part of the conditional effect
            # Note: the condition itself is not part of the effects list
            visit(f.effect, is_positive)
        elif isinstance(f, Forall):
             # Visit the effect part of the universal effect
             # Note: the quantified variables context is lost here,
             # comparing purely based on predicate structure.
            visit(f.effect, is_positive)
        # Other formula types are ignored for atomic effect extraction.

    visit(formula, is_positive=True)
    return effects


def compare_actions_effects(main_action: Action, second_action: Action) -> float:
    """
    Compares the atomic effects of two actions and returns a similarity score (0.0 to 1.0).
    Score = (Number of main_action effects also present in second_action) /
            (Total number of effects in main_action)
    Returns 1.0 if the main action has no effects and second also has none.
    Returns 0.0 if the main action has no effects but second does.
    """
    main_effects = extract_atomic_effects(main_action.effect)
    second_effects = extract_atomic_effects(second_action.effect)

    if not main_effects:
        return 1.0 if not second_effects else 0.0

    common_effects_count = 0
    for effect in main_effects:
        if effect in second_effects:
            common_effects_count += 1

    similarity = common_effects_count / len(main_effects)
    return similarity


def compare_domains(main_filepath: str, second_filepath: str) -> Dict[str, float]:
    """
    Loads two PDDL domain files, compares actions with the same name (case-insensitive),
    and returns a dictionary mapping action names (from the main domain) to their
    effect similarity score (0.0 to 1.0).
    Returns an empty dictionary if domains cannot be loaded.
    """
    main_domain = load_pddl_domain(main_filepath)
    second_domain = load_pddl_domain(second_filepath)

    if main_domain is None or second_domain is None:
        # Return empty dict if loading failed, as no comparison is possible
        return {}

    # Create dictionaries for easy lookup by lowercase action name
    main_actions_map: Dict[str, Action] = {a.name.lower(): a for a in main_domain.actions}
    second_actions_map: Dict[str, Action] = {a.name.lower(): a for a in second_domain.actions}

    action_similarities: Dict[str, float] = {}

    for main_action_name_lower, main_action in main_actions_map.items():
        if main_action_name_lower in second_actions_map:
            second_action = second_actions_map[main_action_name_lower]
            similarity = compare_actions_effects(main_action, second_action)
            # Store similarity using the original name from the main domain
            action_similarities[main_action.name] = similarity
        # Actions not found in the second domain are simply skipped

    return action_similarities

# --- Example Usage (Optional - Can be removed or commented out) ---
# if __name__ == "__main__":
#     # This part is just to show how to use the function.
#     # The compare_domains function itself produces no output.
#     main_file = "path/to/your/main_domain.pddl"  # Replace with actual path
#     second_file = "path/to/your/secondary_domain.pddl" # Replace with actual path
#
#     # Check if example files exist before running
#     if os.path.exists(main_file) and os.path.exists(second_file):
#         results = compare_domains(main_file, second_file)
#
#         print("--- Comparison Results ---")
#         if results:
#             for action_name, score in results.items():
#                 print(f"Action '{action_name}': Similarity = {score:.2%}")
#
#             # Calculate overall average if needed
#             if results:
#                 overall_avg = sum(results.values()) / len(results)
#                 print(f"\nOverall Average Similarity (for matched actions): {overall_avg:.2%}")
#             else:
#                 print("No matching actions found.")
#
#         else:
#             print("Comparison could not be performed (e.g., files not found or invalid).")
#             # Check if files exist if results is empty
#             if not load_pddl_domain(main_file):
#                  print(f"Error loading main file: {main_file}")
#             if not load_pddl_domain(second_file):
#                  print(f"Error loading secondary file: {second_file}")
#
#     else:
#         print("Please replace placeholder paths in the example usage section.")
#         print(f"Missing: {main_file if not os.path.exists(main_file) else ''} {second_file if not os.path.exists(second_file) else ''}")