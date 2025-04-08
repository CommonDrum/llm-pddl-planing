import re
from typing import Dict, List
import os

# Just for testing, we'll comment out the file_management import
# from file_management import *

def parse(filepath: str) -> Dict[str, List[str]]:
    """
    Parse a PDDL domain or problem file to extract actions, predicates, variables, and types.
    
    Args:
        filepath: Path to the PDDL file
        
    Returns:
        Dictionary containing lists of actions, predicates, variables, and types
    """
    actions = []
    predicates = set()
    variables = set()  # Using a set to avoid duplicates
    types = []
    
    with open(filepath, 'r') as file:
        content = file.read()
    
    # Extract types from domain definition
    types_pattern = r'\(:types\s+(.*?)\)'
    types_match = re.search(types_pattern, content, re.DOTALL)
    if types_match:
        types_text = types_match.group(1).strip()
        types = [t.strip() for t in types_text.split()]
    
    # Extract predicates from domain definition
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
    
    # Extract predicates from problem file init section
    init_pattern = r'\(:init\s+(.*?)\)(?=\s*\(:goal|\s*\))'
    init_match = re.search(init_pattern, content, re.DOTALL)
    if init_match:
        init_text = init_match.group(1).strip()
        # Find all predicate instances in the init section
        pred_instances = re.findall(r'\(\s*([A-Za-z-]+)', init_text)
        for pred in pred_instances:
            predicates.add(pred.lower())

    # Extract actions from domain definition
    action_pattern = r'\(:action\s+(\w+(?:-\w+)*)'
    actions = re.findall(action_pattern, content)
     
    # Extract variables
    variable_pattern = r'\?[a-zA-Z0-9_-]+'
    variables = list(set(re.findall(variable_pattern, content)))
    predicates = list(predicates)


    
    return {
        "types": types,
        "predicates": predicates,
        "actions": actions,
        "variables": variables
    }

DOMAIN_FILENAME = "domain.pddl"

def setup_directories():
    processed_dir = "data/processed"
    output_dir = "data/blind"
    fm = FileManager(processed_dir, output_dir)
    problems = sorted(os.listdir(processed_dir))
    return fm, problems, processed_dir, output_dir

def get_domain_path(problem_dir):
    subfolders = sorted([
        f for f in os.listdir(problem_dir)
        if os.path.isdir(os.path.join(problem_dir, f))
    ])
    if not subfolders:
        return None
    first_subfolder = subfolders[0]
    domain_path = os.path.join(problem_dir, first_subfolder, DOMAIN_FILENAME)
    if not os.path.exists(domain_path):
        print(f"Domain file not found in {domain_path}")
        return None
    return domain_path

def parse_domain(domain_path):
    return parse(domain_path)  # Assuming parse is available

def replace_term_case_insensitive(text, term, replacement):
    pattern = r'\b{}\b'.format(re.escape(term))
    return re.sub(pattern, replacement, text, flags=re.IGNORECASE)

def replace_domain_terms(domain_data, actions, init_states):
    # Replace types
    for i, type_name in enumerate(domain_data["types"], start=1):
        blind_type = f"type{i}"
        actions = replace_term_case_insensitive(actions, type_name, blind_type)
        init_states = replace_term_case_insensitive(init_states, type_name, blind_type)
    
    # Replace predicates
    for i, predicate in enumerate(domain_data["predicates"], start=1):
        blind_pred = f"predicate{i}"
        actions = replace_term_case_insensitive(actions, predicate, blind_pred)
        init_states = replace_term_case_insensitive(init_states, predicate, blind_pred)
    
    # Replace actions
    for i, action in enumerate(domain_data["actions"], start=1):
        blind_action = f"action{i}"
        actions = replace_term_case_insensitive(actions, action, blind_action)
        init_states = replace_term_case_insensitive(init_states, action, blind_action)
    
    # Replace variables (assuming variables are prefixed with '?')
    for i, var in enumerate(domain_data["variables"], start=1):
        var_name = var[1:]  # Remove the '?' prefix
        blind_var = f"?var{i}"
        actions = replace_term_case_insensitive(actions, var_name, blind_var)
        init_states = replace_term_case_insensitive(init_states, var_name, blind_var)
    
    return actions, init_states

def write_blind_files(output_dir, actions, init_states):
    os.makedirs(output_dir, exist_ok=True)
    with open(os.path.join(output_dir, "obs.dat"), 'w') as f:
        f.write(actions)
    with open(os.path.join(output_dir, "template.pddl"), 'w') as f:
        f.write(init_states)

def process_problem(problem_name, fm, processed_dir, output_dir):
    fm.add_all(problem_name)
    all_problems = fm.get_all()
    if not all_problems or len(all_problems[0]) < 2:
        return
    
    init_states, actions = all_problems[0][0], all_problems[0][1]
    problem_dir = os.path.join(processed_dir, problem_name)
    
    if not os.path.isdir(problem_dir):
        return
    
    domain_path = get_domain_path(problem_dir)
    if not domain_path:
        return
    
    domain_data = parse_domain(domain_path)
    blind_actions, blind_init = replace_domain_terms(domain_data, actions, init_states)
    
    output_dir = os.path.join(output_dir, problem_name)
    write_blind_files(output_dir, blind_actions, blind_init)
    fm.flush()

if __name__ == "__main__":
    fm, problems, processed_dir, output_dir = setup_directories()
    for problem in problems:
        process_problem(problem, fm, processed_dir, output_dir)
