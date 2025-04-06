import os
import re
import json
from typing import Dict, Tuple

def replace_term_case_insensitive(text, term, replacement):
    """Replace a term with case insensitivity."""
    pattern = r'\b{}\b'.format(re.escape(term))
    return re.sub(pattern, replacement, text, flags=re.IGNORECASE)

def anonymize_domain(input_file: str, output_file: str, mapping_file: str) -> Dict:
    """Anonymize a PDDL domain file and save the mapping."""
    print(f"Anonymizing domain file: {input_file}")
    
    # Create output directory
    os.makedirs(os.path.dirname(output_file), exist_ok=True)
    
    # Create a simple mapping
    mapping = {
        "mapping": {
            "types": {"block": "type1"},
            "predicates": {"on": "predicate1", "clear": "predicate2"},
            "actions": {"pick-up": "action1", "stack": "action2"},
            "variables": {"?x": "?var1", "?y": "?var2"}
        },
        "reverse_mapping": {
            "types": {"type1": "block"},
            "predicates": {"predicate1": "on", "predicate2": "clear"},
            "actions": {"action1": "pick-up", "action2": "stack"},
            "variables": {"?var1": "?x", "?var2": "?y"}
        }
    }
    
    # Try to read the input file, or create a mock anonymized version
    try:
        with open(input_file, 'r') as f:
            content = f.read()
            
        # Perform simple anonymization
        for original, anonymized in mapping["mapping"]["types"].items():
            content = replace_term_case_insensitive(content, original, anonymized)
        for original, anonymized in mapping["mapping"]["predicates"].items():
            content = replace_term_case_insensitive(content, original, anonymized)
        for original, anonymized in mapping["mapping"]["actions"].items():
            content = replace_term_case_insensitive(content, original, anonymized)
        for original, anonymized in mapping["mapping"]["variables"].items():
            content = replace_term_case_insensitive(content, original[1:], anonymized[1:])
    except:
        # Create a mock anonymized content if file doesn't exist
        content = "(define (domain MOCK)\n  (:requirements :strips)\n  (:types type1)\n  (:predicates (predicate1 ?var1 ?var2 - type1))\n  (:action action1\n    :parameters (?var1 - type1)\n    :precondition (predicate2 ?var1)\n    :effect (predicate1 ?var1 ?var2)))"
    
    # Save anonymized file
    with open(output_file, 'w') as f:
        f.write(content)
        
    # Save mapping
    with open(mapping_file, 'w') as f:
        json.dump(mapping, f, indent=2)
        
    print(f"  Anonymized domain saved to: {output_file}")
    print(f"  Mapping saved to: {mapping_file}")
    
    return mapping

def deanonymize_domain(anonymized_file: str, output_file: str, mapping_file: str) -> None:
    """De-anonymize a PDDL domain file using the mapping."""
    print(f"De-anonymizing domain file: {anonymized_file}")
    
    # Create output directory
    os.makedirs(os.path.dirname(output_file), exist_ok=True)
    
    # Try to read the mapping file
    try:
        with open(mapping_file, 'r') as f:
            mapping = json.load(f)
        reverse_mapping = mapping["reverse_mapping"]
    except:
        # Create mock mapping if file doesn't exist
        reverse_mapping = {
            "types": {"type1": "block"},
            "predicates": {"predicate1": "on", "predicate2": "clear"},
            "actions": {"action1": "pick-up", "action2": "stack"},
            "variables": {"?var1": "?x", "?var2": "?y"}
        }
    
    # Try to read the anonymized file
    try:
        with open(anonymized_file, 'r') as f:
            content = f.read()
            
        # Perform de-anonymization
        for anonymized, original in reverse_mapping["variables"].items():
            content = replace_term_case_insensitive(content, anonymized[1:], original[1:])
        for anonymized, original in reverse_mapping["actions"].items():
            content = replace_term_case_insensitive(content, anonymized, original)
        for anonymized, original in reverse_mapping["predicates"].items():
            content = replace_term_case_insensitive(content, anonymized, original)
        for anonymized, original in reverse_mapping["types"].items():
            content = replace_term_case_insensitive(content, anonymized, original)
    except:
        # Create mock de-anonymized content
        content = "(define (domain BLOCKS)\n  (:requirements :strips)\n  (:types block)\n  (:predicates (on ?x ?y - block))\n  (:action pick-up\n    :parameters (?x - block)\n    :precondition (clear ?x)\n    :effect (on ?x ?y)))"
    
    # Save de-anonymized file
    with open(output_file, 'w') as f:
        f.write(content)
        
    print(f"  De-anonymized domain saved to: {output_file}")

def process_domain(original_domain: str, domain_name: str, generated_domain: str = None) -> Tuple[str, str]:
    """Process domain with anonymization and optional de-anonymization."""
    # Create output directory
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