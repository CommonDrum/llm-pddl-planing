import json
import re
import os

def replace_term(text, term, replacement, case_sensitive=False):
    """Replace a term in the text, preserving word boundaries"""
    # Escape special regex characters in the term
    escaped_term = re.escape(term)
    # Replace the term with word boundary checks
    flags = 0 if case_sensitive else re.IGNORECASE
    pattern = r'\b{}\b'.format(escaped_term)
    return re.sub(pattern, replacement, text, flags=flags)

def anonymize_file(input_file, mapping_file, output_file=None):
    """
    Anonymize a PDDL file using the mapping
    
    Args:
        input_file: Path to the PDDL file to anonymize
        mapping_file: Path to the JSON mapping file
        output_file: Path to save the anonymized file (default: inputfile-anon.pddl)
    
    Returns:
        Path to the anonymized file
    """
    if output_file is None:
        filename, ext = os.path.splitext(input_file)
        output_file = f"{filename}-anon{ext}"
    
    # Read the mapping
    with open(mapping_file, 'r') as f:
        mapping = json.load(f)
    
    # Read the input file
    with open(input_file, 'r') as f:
        content = f.read()
    
    # Apply each type of mapping
    anonymized_content = content
    
    # Replace types
    for type_name, anon_type in mapping["types"].items():
        anonymized_content = replace_term(anonymized_content, type_name, anon_type)
    
    # Replace predicates
    for predicate, anon_pred in mapping["predicates"].items():
        anonymized_content = replace_term(anonymized_content, predicate, anon_pred)
    
    # Replace actions
    for action, anon_action in mapping["actions"].items():
        anonymized_content = replace_term(anonymized_content, action, anon_action)
    
    # Replace variables
    for var, anon_var in mapping["variables"].items():
        anonymized_content = replace_term(anonymized_content, var, anon_var)
    
    # Replace objects
    for obj, anon_obj in mapping["objects"].items():
        anonymized_content = replace_term(anonymized_content, obj, anon_obj)
    
    # Write the anonymized content to the output file
    os.makedirs(os.path.dirname(output_file), exist_ok=True)
    with open(output_file, 'w') as f:
        f.write(anonymized_content)
    
    return output_file

def deanonymize_file(input_file, mapping_file, output_file=None):
    """
    Deanonymize a PDDL file using the mapping
    
    Args:
        input_file: Path to the anonymized PDDL file
        mapping_file: Path to the JSON mapping file
        output_file: Path to save the deanonymized file (default: inputfile-deanon.pddl)
    
    Returns:
        Path to the deanonymized file
    """
    if output_file is None:
        filename, ext = os.path.splitext(input_file)
        output_file = f"{filename}-deanon{ext}"
    
    # Read the mapping
    with open(mapping_file, 'r') as f:
        mapping = json.load(f)
    
    # Read the input file
    with open(input_file, 'r') as f:
        content = f.read()
    
    # Create reverse mapping
    reverse_mapping = {
        "types": {v: k for k, v in mapping["types"].items()},
        "predicates": {v: k for k, v in mapping["predicates"].items()},
        "actions": {v: k for k, v in mapping["actions"].items()},
        "objects": {v: k for k, v in mapping["objects"].items()},
        "variables": {v: k for k, v in mapping["variables"].items()}
    }
    
    deanonymized_content = content
    
    for anon_type, type_name in reverse_mapping["types"].items():
        deanonymized_content = replace_term(deanonymized_content, anon_type, type_name)
    
    for anon_pred, predicate in reverse_mapping["predicates"].items():
        deanonymized_content = replace_term(deanonymized_content, anon_pred, predicate)
    
    for anon_action, action in reverse_mapping["actions"].items():
        deanonymized_content = replace_term(deanonymized_content, anon_action, action)
    
    for anon_var, var in reverse_mapping["variables"].items():
        deanonymized_content = replace_term(deanonymized_content, anon_var, var)
    
    for anon_obj, obj in reverse_mapping["objects"].items():
        deanonymized_content = replace_term(deanonymized_content, anon_obj, obj)

    os.makedirs(os.path.dirname(output_file), exist_ok=True)
    with open(output_file, 'w') as f:
        f.write(deanonymized_content)
    
    return output_file