from anonymization.mappings_translation import anonymize_file, deanonymize_file
from anonymization.mappings_file_creation import generate_mapping
from os import path
import os
import json
import logging
from dotenv import load_dotenv


logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')

load_dotenv()

INPUT_DIR = os.getenv("INPUT_DIR")
ANON_DIR = os.getenv("ANON_DIR")
OUTPUT_DIR = os.getenv("OUTPUT_DIR")

TEMPLATE_FILE_NAME =    os.getenv("TEMPLATE_FILE_NAME")
ACTION_TRACE_FILE_NAME = os.getenv("ACTION_TRACE_FILE_NAME")
DOMIAN_FILE_NAME =  os.getenv("DOMAIN_FILE_NAME")

'''
    This script can be used to:
    1. Generate mappings for PDDL files and anonymize them.
    2. Anonymize PDDL files using the generated mappings.
    3. Deanonymize PDDL files using the generated mappings.

'''

def generate_mappings():
    for directory in os.listdir(INPUT_DIR):
        input_dir = os.path.join(INPUT_DIR, directory)

        mapping_file_path = os.path.join(input_dir, "mapping.json")
        template_file_path = os.path.join(input_dir, TEMPLATE_FILE_NAME)
        domain_file_path = os.path.join(input_dir, DOMIAN_FILE_NAME)

        logging.info(f"Generating mapping for {directory}...")
        logging.info(f"Domain file: {domain_file_path}")
        logging.info(f"Template file: {template_file_path}")
        logging.info(f"Mapping file: {mapping_file_path}")


        mapping = generate_mapping(template_file_path, domain_file_path, mapping_file_path)

def anonymize():

    for directory in os.listdir(INPUT_DIR):
        input_dir = os.path.join(INPUT_DIR, directory)
        anon_dir = os.path.join(ANON_DIR, directory)
        output_dir = os.path.join(OUTPUT_DIR, directory)

        if not os.path.exists(anon_dir):
            os.makedirs(anon_dir)

        if not os.path.exists(output_dir):
            os.makedirs(output_dir)

        mapping_file_path = os.path.join(input_dir, "mapping.json")
        template_file_path = os.path.join(input_dir, TEMPLATE_FILE_NAME)
        action_trace_file_path = os.path.join(input_dir, ACTION_TRACE_FILE_NAME)


        with open(mapping_file_path, 'r') as f:
            mapping = json.load(f)
        with open(template_file_path, 'r') as f:
            template = f.read()
        with open(action_trace_file_path, 'r') as f:
            action_trace = f.read()

        anon_template = replace_all(template, mapping)
        anon_action_trace = replace_all(action_trace, mapping)

        with open(os.path.join(anon_dir, "anon-" + TEMPLATE_FILE_NAME), 'w') as f:
            f.write(anon_template)
        with open(os.path.join(anon_dir, "anon-" + ACTION_TRACE_FILE_NAME), 'w') as f:
            f.write(anon_action_trace)

def replace_all(content, mapping, direction="anon"):
    # Process in the correct order - objects first, then other elements
    # The order is important as objects can be part of predicates and actions
    categories = ["objects", "variables", "types", "predicates", "actions"]

    for category in categories:
        if category in mapping:
            for sub_key, sub_value in mapping[category].items():
                if direction == "anon":
                    content = content.replace(sub_key, sub_value)
                else:
                    content = content.replace(sub_value, sub_key)

    return content

def deanonymize():
    for directory in os.listdir(OUTPUT_DIR):
        for file in os.listdir(os.path.join(OUTPUT_DIR, directory)):
            if "anon" in file:
                input_file = os.path.join(OUTPUT_DIR, directory, file)
                mapping_file_path = os.path.join(INPUT_DIR, directory, "mapping.json")
                output_file = os.path.join(OUTPUT_DIR, directory, file.replace("anon-", "deanon-"))
                with open(mapping_file_path, 'r') as f:
                    mapping = json.load(f)
                with open(input_file, 'r') as f:
                    content = f.read()
                deanonymized_content = replace_all(content, mapping, direction="deanon")
                with open(output_file, 'w') as f:
                    f.write(deanonymized_content)
                logging.info(f"Deanonymized file saved to {output_file}")

if __name__ == "__main__":
    #generate_mappings()
    #anonymize()
    deanonymize()
