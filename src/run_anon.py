from generation import *
from anonymization.anonymize import anonymize_file, deanonymize_file
from os import path
import os

INPUT_DIR = "data/input"
OUTPUT_DIR = "data/anonymized"



for problem_name in os.listdir(INPUT_DIR):

    try:
        mapping_file = path.join(INPUT_DIR, problem_name, "mapping-" + problem_name + ".json")
        anonymize_file(path.join(INPUT_DIR, problem_name, "input-template.pddl"), mapping_file, path.join(OUTPUT_DIR, problem_name, "anon-input-template.pddl"))
        anonymize_file(path.join(INPUT_DIR, problem_name, "input-obs.dat"), mapping_file, path.join(OUTPUT_DIR, problem_name, "anon-input-obs.dat"))
        print(f"Anonymized {problem_name}")

    except Exception as e:
        print(f"Error anonymizing {problem_name}: {e}")


