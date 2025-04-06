import os
import json
from typing import Dict, List, Tuple
import re
import sys
sys.path.append("/Users/karolhetman/Dev/llm-pddl-planing")
from src.parser import parse, replace_term_case_insensitive

def anonymize_domain(input_file: str, output_file: str, mapping_file: str) -> Dict:
    """
    Anonymize a PDDL domain file and save the mapping for later de-anonymization
    
    Args:
        input_file: Path to original PDDL domain file
        output_file: Path to save anonymized PDDL domain file
        mapping_file: Path to save the mapping between original and anonymized terms
        
    Returns:
        Dictionary containing the mapping
    """
    # Parse the domain file
    domain_data = parse(input_file)
    
    # Create a mapping dictionary
    mapping = {
        "types": {},
        "predicates": {},
        "actions": {},
        "variables": {}
    }
    
    # Create reverse mapping for de-anonymization
    reverse_mapping = {
        "types": {},
        "predicates": {},
        "actions": {},
        "variables": {}
    }
    
    # Read the original content
    with open(input_file, 'r') as file:
        content = file.read()
    
    # Anonymize content
    anonymized_content = content
    
    # Anonymize types
    for i, type_name in enumerate(domain_data["types"], start=1):
        blind_type = f"type{i}"
        mapping["types"][type_name] = blind_type
        reverse_mapping["types"][blind_type] = type_name
        anonymized_content = replace_term_case_insensitive(anonymized_content, type_name, blind_type)
    
    # Anonymize predicates
    for i, predicate in enumerate(domain_data["predicates"], start=1):
        blind_pred = f"predicate{i}"
        mapping["predicates"][predicate] = blind_pred
        reverse_mapping["predicates"][blind_pred] = predicate
        anonymized_content = replace_term_case_insensitive(anonymized_content, predicate, blind_pred)
    
    # Anonymize actions
    for i, action in enumerate(domain_data["actions"], start=1):
        blind_action = f"action{i}"
        mapping["actions"][action] = blind_action
        reverse_mapping["actions"][blind_action] = action
        anonymized_content = replace_term_case_insensitive(anonymized_content, action, blind_action)
    
    # Anonymize variables
    for i, var in enumerate(domain_data["variables"], start=1):
        var_name = var[1:] if var.startswith('?') else var  # Remove the '?' prefix if present
        blind_var = f"?var{i}"
        mapping["variables"][var] = blind_var
        reverse_mapping["variables"][blind_var] = var
        anonymized_content = replace_term_case_insensitive(anonymized_content, var_name, blind_var[1:])  # Remove '?' for replacement
    
    # Save anonymized file
    os.makedirs(os.path.dirname(output_file), exist_ok=True)
    with open(output_file, 'w') as file:
        file.write(anonymized_content)
    
    # Save mapping for later de-anonymization
    os.makedirs(os.path.dirname(mapping_file), exist_ok=True)
    with open(mapping_file, 'w') as file:
        json.dump({"mapping": mapping, "reverse_mapping": reverse_mapping}, file, indent=2)
    
    return {"mapping": mapping, "reverse_mapping": reverse_mapping}

def deanonymize_domain(anonymized_file: str, output_file: str, mapping_file: str) -> None:
    """
    De-anonymize a PDDL domain file using the mapping created during anonymization
    
    Args:
        anonymized_file: Path to anonymized PDDL domain file
        output_file: Path to save de-anonymized PDDL domain file
        mapping_file: Path to the mapping file
    """
    # Load the mapping
    with open(mapping_file, 'r') as file:
        mapping_data = json.load(file)
    
    reverse_mapping = mapping_data["reverse_mapping"]
    
    # Read the anonymized content
    with open(anonymized_file, 'r') as file:
        anonymized_content = file.read()
    
    # De-anonymize content
    deanonymized_content = anonymized_content
    
    # De-anonymize each category in reverse order (variables, actions, predicates, types)
    # This prevents issues with partial matches
    
    # De-anonymize variables
    for blind_var, original_var in reverse_mapping["variables"].items():
        original_name = original_var[1:] if original_var.startswith('?') else original_var
        blind_name = blind_var[1:] if blind_var.startswith('?') else blind_var
        deanonymized_content = replace_term_case_insensitive(deanonymized_content, blind_name, original_name)
    
    # De-anonymize actions
    for blind_action, original_action in reverse_mapping["actions"].items():
        deanonymized_content = replace_term_case_insensitive(deanonymized_content, blind_action, original_action)
    
    # De-anonymize predicates
    for blind_pred, original_pred in reverse_mapping["predicates"].items():
        deanonymized_content = replace_term_case_insensitive(deanonymized_content, blind_pred, original_pred)
    
    # De-anonymize types
    for blind_type, original_type in reverse_mapping["types"].items():
        deanonymized_content = replace_term_case_insensitive(deanonymized_content, blind_type, original_type)
    
    # Save de-anonymized file
    os.makedirs(os.path.dirname(output_file), exist_ok=True)
    with open(output_file, 'w') as file:
        file.write(deanonymized_content)

def process_domain(original_domain: str, domain_name: str, generated_domain: str = None) -> Tuple[str, str]:
    """
    Process a domain by anonymizing it, then de-anonymizing the generated domain if provided
    
    Args:
        original_domain: Path to the original domain file
        domain_name: Name identifier for the domain (used in filenames)
        generated_domain: Path to the generated domain file (if available)
        
    Returns:
        Tuple of (anonymized_path, deanonymized_path)
    """
    # Create output directories
    output_dir = os.path.join("data", "output", domain_name)
    os.makedirs(output_dir, exist_ok=True)
    
    # Anonymize original domain
    anonymized_path = os.path.join(output_dir, f"anonymized-{domain_name}.pddl")
    mapping_path = os.path.join(output_dir, f"mapping-{domain_name}.json")
    anonymize_domain(original_domain, anonymized_path, mapping_path)
    
    # De-anonymize generated domain if provided
    deanonymized_path = None
    if generated_domain:
        deanonymized_path = os.path.join(output_dir, f"deanonymized-{domain_name}.pddl")
        deanonymize_domain(generated_domain, deanonymized_path, mapping_path)
    
    return anonymized_path, deanonymized_path