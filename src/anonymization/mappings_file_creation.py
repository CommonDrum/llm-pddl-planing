from .mappings_generation import *
import os
import json


def generate_mapping(domain_file_path, template_file_path, mapping_file_path):
    """
    Generate a mapping file for a PDDL domain file.

    Args:
        domain_file_path: Path to the PDDL domain file
        mapping_file_path: Path to save the mapping file

    Returns:
        Path to the generated mapping file
    """

    domain_mapping = parse_pddl_domain(domain_file_path)
    template_mapping = parse_pddl_domain(template_file_path)

    combined_mapping = {
        "types": {**domain_mapping["types"], **template_mapping["types"]},
        "predicates": {**domain_mapping["predicates"], **template_mapping["predicates"]},
        "actions": {**domain_mapping["actions"], **template_mapping["actions"]},
        "variables": {**domain_mapping["variables"], **template_mapping["variables"]},
        "objects": {**domain_mapping["objects"], **template_mapping["objects"]}
    }

    with open(mapping_file_path, 'w') as f:
        json.dump(combined_mapping, f, indent=4)

    return mapping_file_path




if __name__ == "__main__":

    if len(sys.argv) != 4:
        print("Usage: python generate_mapping.py <domain_file_path> <template_file_path> <mapping_file_path>")
        sys.exit(1)

    domain_file = sys.argv[1]
    template_file = sys.argv[2]
    mapping_file = sys.argv[3]

    generate_mapping(domain_file, template_file, mapping_file)
