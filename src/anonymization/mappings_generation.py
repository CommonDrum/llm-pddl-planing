import re
import sys
from collections import OrderedDict
import json

def parse_pddl_domain(domain_file_path):
    mapping = {
        "types": {},
        "predicates": {},
        "actions": {},
        "variables": {},
        "objects": {}  # Added objects mapping
    }

    type_counter = 1
    predicate_counter = 1
    action_counter = 1
    variable_counter = 1
    object_counter = 1  # Added object counter

    try:
        with open(domain_file_path, 'r', encoding='utf-8') as f:
            pddl_content = f.read()

        pddl_content = re.sub(r';.*', '', pddl_content)
        pddl_content = pddl_content.replace('\n', ' ')
        pddl_content = re.sub(r'\s+', ' ', pddl_content).strip()

        # Parse types section
        types_match = re.search(r':types\s+\((.*?)\)', pddl_content)
        if types_match:
            types_section = types_match.group(1).strip()
            raw_types = re.split(r'\s+', types_section)
            current_types = []
            for item in raw_types:
                if item == '-':
                    if raw_types.index(item) + 1 < len(raw_types):
                         supertype = raw_types[raw_types.index(item) + 1]
                         for sub in current_types:
                              if sub not in mapping["types"]:
                                 mapping["types"][sub] = f"type{type_counter}"
                                 type_counter += 1
                         current_types = []
                elif item:
                     current_types.append(item)
            for item in current_types:
                 if item not in mapping["types"]:
                    mapping["types"][item] = f"type{type_counter}"
                    type_counter += 1

        # Parse objects section
        objects_match = re.search(r':objects\s+\((.*?)\)\s*(?=\s*:|\s*\)\s*\))', pddl_content)
        if not objects_match:
            objects_match = re.search(r'\(:objects\s+(.*?)\)', pddl_content)

        if objects_match:
            objects_content = objects_match.group(1).strip()
            raw_objects = re.split(r'\s+', objects_content)
            current_objects = []
            for item in raw_objects:
                if item == '-':
                    if raw_objects.index(item) + 1 < len(raw_objects):
                        obj_type = raw_objects[raw_objects.index(item) + 1]
                        for obj in current_objects:
                            if obj not in mapping["objects"]:
                                mapping["objects"][obj] = f"object{object_counter}"
                                object_counter += 1
                        current_objects = []
                elif item:
                    current_objects.append(item)
            # Handle remaining objects without type specification
            for obj in current_objects:
                if obj not in mapping["objects"]:
                    mapping["objects"][obj] = f"object{object_counter}"
                    object_counter += 1

        # Parse predicates section
        predicates_match = re.search(r':predicates\s+\((.*?)\)\s*(?=\s*:|\s*\)\s*\))', pddl_content)
        if not predicates_match:
             predicates_match = re.search(r':predicates\s+\((.*?)\)', pddl_content)

        if predicates_match:
            predicates_content_within_parens = predicates_match.group(1).strip()
            predicate_definitions = re.findall(r'\(([^)]+)\)', predicates_content_within_parens)
            for pred_def in predicate_definitions:
                pred_name = pred_def.split(maxsplit=1)[0]
                if pred_name not in mapping["predicates"]:
                    mapping["predicates"][pred_name] = f"predicate{predicate_counter}"
                    predicate_counter += 1

        # Parse actions section
        actions_matches = re.findall(r'(:action\s+[^)]+\s+:parameters\s+\((.*?)\)\s*(?=\s*:|\s*\)\s*\)))', pddl_content)
        if not actions_matches:
             actions_matches = re.findall(r'(:action\s+[^)]+\s+:parameters\s+\((.*?)\))', pddl_content)

        for action_match in actions_matches:
            action_header = action_match[0]
            parameters_section = action_match[1].strip()

            action_name_match = re.search(r':action\s+([^)\s]+)', action_header)
            if action_name_match:
                action_name = action_name_match.group(1)
                if action_name not in mapping["actions"]:
                    mapping["actions"][action_name] = f"action{action_counter}"
                    action_counter += 1

                raw_parameters = re.split(r'\s+', parameters_section)
                current_variables = []
                for item in raw_parameters:
                     if item.startswith('?'):
                        current_variables.append(item)
                     elif item == '-':
                         for var in current_variables:
                            if var not in mapping["variables"]:
                                mapping["variables"][var] = f"var{variable_counter}"
                                variable_counter += 1
                         current_variables = []
                for var in current_variables:
                    if var not in mapping["variables"]:
                        mapping["variables"][var] = f"var{variable_counter}"
                        variable_counter += 1

    except FileNotFoundError:
        print(f"Error: Domain file not found at {domain_file_path}")
        return {}
    except Exception as e:
        print(f"Error parsing PDDL file: {e}")
        return {}

    sorted_mapping = {
        "types": OrderedDict(sorted(mapping["types"].items())),
        "predicates": OrderedDict(sorted(mapping["predicates"].items())),
        "actions": OrderedDict(sorted(mapping["actions"].items())),
        "variables": OrderedDict(sorted(mapping["variables"].items())),
        "objects": OrderedDict(sorted(mapping["objects"].items()))  # Added sorted objects
    }

    return sorted_mapping

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python parse_pddl.py <domain_file_path>")
        sys.exit(1)

    domain_file = sys.argv[1]
    parsed_mapping = parse_pddl_domain(domain_file)

    if parsed_mapping:
        print(json.dumps(parsed_mapping, indent=2))
