# I hate classes lets go with functional approach.
import re
from typing import Dict, List
import os

def parse(filepath: str) -> Dict[str, List[str]]:
    """
    Parse a PDDL domain file to extract actions, predicates, variables, and types.
    
    Args:
        filepath: Path to the PDDL domain file
        
    Returns:
        Dictionary containing lists of actions, predicates, variables, and types
    """
    actions = []
    predicates = []
    variables = set()  # Using a set to avoid duplicates
    types = []
    
    with open(filepath, 'r') as file:
        content = file.read()
    
    types_pattern = r'\(:types\s+(.*?)\)'
    types_match = re.search(types_pattern, content, re.DOTALL)
    if types_match:
        types_text = types_match.group(1).strip()
        types = [t.strip() for t in types_text.split()]
    
    predicates_pattern = r'\(:predicates\s+(.*?)\)'
    predicates_match = re.search(predicates_pattern, content, re.DOTALL)
    predicates = []

    if predicates_match:
        predicates_text = predicates_match.group(1).strip()
        predicate_lines = re.findall(r'\([^()]+(?:\s+[^()]+)*\)', predicates_text)
        for line in predicate_lines:
            predicate_match = re.match(r'\(\s*(\w+)', line)
            if predicate_match:
                predicate_name = predicate_match.group(1)
                predicates.append(predicate_name)    

    action_pattern = r'\(:action\s+(\w+(?:-\w+)*)'
    actions = re.findall(action_pattern, content)

    variable_pattern = r'\?[a-zA-Z0-9_-]+'
    variables = list(set(re.findall(variable_pattern, content)))
    
    return {
        "types": types,
        "predicates": predicates,
        "actions": actions,
        "variables": variables
    }

if __name__ == "__main__":
    domain_file = "domain.pddl"
    if not os.path.exists(domain_file):
        possible_paths = [
            os.path.join("data", domain_file),
            os.path.join("..", "data", domain_file),
            os.path.join("data", "input", domain_file)
        ]
        for path in possible_paths:
            if os.path.exists(path):
                domain_file = path
                break
    
    if os.path.exists(domain_file):
        print(f"Loading {domain_file}...")
        result = parse(domain_file)
        
        print("\nTypes:")
        for t in result["types"]:
            print(f"  - {t}")
            
        print("\nPredicates:")
        for p in result["predicates"]:
            print(f"  - {p}")
            
        print("\nActions:")
        for a in result["actions"]:
            print(f"  - {a}")
            
        print("\nVariables:")
        for v in result["variables"]:
            print(f"  - {v}")
    else:
        print(f"Error: Could not find {domain_file}")
        print("Please place a domain.pddl file in the current directory or in a data subdirectory.")
