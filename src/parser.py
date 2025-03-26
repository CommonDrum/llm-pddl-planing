# I hate classes lets go with functional approach.
import re
from typing import Dict, List
import os

from file_management.py import *

def parse(filepath: str) -> Dict[str, List[str]]:
    """
    Parse a PDDL domain file to extract actions, predicates, variables, and types.
    
    Args:
        filepath: Path to the PDDL domain file
        
    Returns:
        Dictionary containing lists of actions, predicates, variables, and types
    """
    actions = []
    predicates = set()
    variables = set()  # Using a set to avoid duplicates
    types = []
    
    with open(filepath, 'r') as file:
        content = file.read()
    
    types_pattern = r'\(:types\s+(.*?)\)'
    types_match = re.search(types_pattern, content, re.DOTALL)
    if types_match:
        types_text = types_match.group(1).strip()
        types = [t.strip() for t in types_text.split()]
    
    predicates_pattern = r'\(:predicates\s+(.*)\)'
    predicates_match = re.search(predicates_pattern, content, re.DOTALL)
    if predicates_match:
        predicates_text = predicates_match.group(1).strip()
        predicate_lines = re.findall(r'\([^()]+\)', predicates_text)
        for line in predicate_lines:
            predicate_match = re.match(r'\(\s*(\w+)', line)
            if predicate_match:
                predicate_name = predicate_match.group(1)
                predicates.add(predicate_name)   

    action_pattern = r'\(:action\s+(\w+(?:-\w+)*)'
    actions = re.findall(action_pattern, content)

    variable_pattern = r'\?[a-zA-Z0-9_-]+'
    variables = list(set(re.findall(variable_pattern, content)))
    predicates = list(predicates)


    
    return {
        "types": types,
        "predicates": predicates,
        "actions": actions,
        "variables": variables
    }

if __name__ == "__main__":

    PROCESSED_DIR = "data/processed"
    OUTPUT_DIR = "data/blind"
    DOMAIN_FILENAME = "domain.pddl"
    fm = FileManager(PROCESSED_DIR,OUTPUT_DIR)
    problems_dataset = sorted(os.listdir(PROCESSED_DIR))
    
    for problem_name in problems_dataset:

        fm.add_all(problem_name)
        all_problems = fm.get_all()
        all_init_states = all_problems[0][0]
        all_actions = all_problems[0][1]




        # Get the first folder in the problem directory
        problem_dir = os.path.join(PROCESSED_DIR, problem_name)
        if not os.path.isdir(problem_dir):
            continue
            
        subfolders = sorted([f for f in os.listdir(problem_dir) 
                            if os.path.isdir(os.path.join(problem_dir, f))])
        
        if not subfolders:
            continue
            
        first_subfolder = subfolders[0]
        domain_path = os.path.join(problem_dir, first_subfolder, DOMAIN_FILENAME)
        
        if not os.path.exists(domain_path):
            print(f"Domain file not found in {domain_path}")
            continue
            
        parsed_data = parse(domain_path)
        
        with open(domain_path, 'r') as file:
            domain_content = file.read()
            
        modified_content = domain_content
        
        for i, type_name in enumerate(parsed_data["types"]):
            blind_type = f"type{i+1}"
            modified_content = re.sub(r'\b' + re.escape(type_name) + r'\b', blind_type, modified_content)
        
        for i, predicate in enumerate(parsed_data["predicates"]):
            blind_predicate = f"predicate{i+1}"
            modified_content = re.sub(r'\b' + re.escape(predicate) + r'\b', blind_predicate, modified_content)
        
        for i, action in enumerate(parsed_data["actions"]):
            blind_action = f"action{i+1}"
            modified_content = re.sub(r'\b' + re.escape(action) + r'\b', blind_action, modified_content)
        
        for i, variable in enumerate(parsed_data["variables"]):
            var_name = variable[1:]
            blind_var = f"?var{i+1}"
            modified_content = re.sub(r'\?' + re.escape(var_name) + r'\b', blind_var, modified_content)
        
        output_problem_dir = os.path.join(OUTPUT_DIR, problem_name)
        os.makedirs(output_problem_dir, exist_ok=True)
        
        output_path = os.path.join(output_problem_dir, DOMAIN_FILENAME)
        with open(output_path, 'w') as file:
            file.write(modified_content)
            
        print(f"Processed {problem_name}: {len(parsed_data['actions'])} actions, "
              f"{len(parsed_data['predicates'])} predicates, "
              f"{len(parsed_data['types'])} types, "
              f"{len(parsed_data['variables'])} variables")

