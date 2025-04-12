from pddl import parse_domain
import argparse
import sys

def print_action_details(domain_filepath):
    print(f"Loading domain: {domain_filepath}")
    domain = parse_domain(domain_filepath)
    for action in domain.actions:
        print(f"Action: {action.name}")
        print(f"  Parameters: {action.parameters}")
        print(f"  Preconditions: {action.precondition}")
        print(f"  Effects: {action.effect}")
        for effect in action.effect:
            print(f"    Effect: {effect}")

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
