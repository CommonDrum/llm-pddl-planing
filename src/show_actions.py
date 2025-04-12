import pddl
import argparse
import sys

def print_action_details(domain_filepath):
    print(f"Loading domain: {domain_filepath}")
    try:
        domain = pddl.parse_domain(domain_filepath)
    except FileNotFoundError:
        print(f"Error: Domain file not found at '{domain_filepath}'", file=sys.stderr)
        return
    except Exception as e:
        print(f"Error parsing domain file '{domain_filepath}': {e}", file=sys.stderr)
        return

    print(f"\n--- Actions in Domain: {getattr(domain, 'name', 'UnnamedDomain')} ---")

    actions_list = []
    if hasattr(domain, 'actions'):
        actions_attr = domain.actions
        if isinstance(actions_attr, list):
            actions_list = actions_attr
        elif isinstance(actions_attr, dict):
            actions_list = list(actions_attr.values())
        else:
            print("Warning: domain.actions is not a list or dict.", file=sys.stderr)
            return
    else:
        print("Warning: Domain object appears to have no 'actions' attribute.", file=sys.stderr)
        return

    if not actions_list:
        print("No actions found in the domain.")
        return

    for i, action in enumerate(actions_list):
        action_name = getattr(action, 'name', f'UnnamedAction_{i+1}')
        print(f"\nAction: {action_name}")

        parameters = getattr(action, 'parameters', [])
        if parameters:
            param_strs = []
            for p in parameters:
                p_name = getattr(p, 'name', '?')
                # type_tags is often a frozenset in this library
                p_type_tags = getattr(p, 'type_tags', set())
                if p_type_tags:
                     # Join multiple types if present, handle single type
                    type_str = "- " + ", ".join(sorted(list(p_type_tags)))
                else:
                    type_str = ""
                param_strs.append(f"{p_name} {type_str}".strip())
            print(f"  Parameters: ({' '.join(param_strs)})")
        else:
            print("  Parameters: ()")

        precondition = getattr(action, 'precondition', None)
        print(f"  Precondition: {precondition}")

        effect = getattr(action, 'effect', None)
        print(f"  Effect: {effect}")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description="Load a PDDL domain file and print details of its actions."
        )
    parser.add_argument(
        "domain_file",
        metavar="DOMAIN_FILE",
        help="Path to the PDDL domain file."
        )
    args = parser.parse_args()

    print_action_details(args.domain_file)
