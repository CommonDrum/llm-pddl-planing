from generation import *
from anonymization.anonymize import anonymize_file, deanonymize_file
from os import path
import os

INPUT_DIR = "data/input/construction"
ANON_DIR = "data/anonymized/construction"
OUTPUT_DIR = "data/output"


def deanonymize_domains():
    for problem_name in os.listdir(OUTPUT_DIR):
        try:
            problem_dir = path.join(OUTPUT_DIR, problem_name)
            for filename in os.listdir(problem_dir):
                if 'anon' in filename:
                    mapping_file = path.join(INPUT_DIR, problem_name, "mapping-" + problem_name + ".json")
                    input_file = path.join(problem_dir, filename)
                    output_file = path.join(problem_dir, filename.replace('anon-', 'deanonymized-'))
                    deanonymize_file(input_file, mapping_file, output_file)
                    print(f"Deanonymized {filename} in {problem_name}")

        except Exception as e:
            print(f"Error deanonymizing {problem_name}: {e}")

def anonymize_input():
    for problem_name in os.listdir(INPUT_DIR):

        try:
            mapping_file = path.join(INPUT_DIR, problem_name, "mapping-" + problem_name + ".json")
            anonymize_file(path.join(INPUT_DIR, problem_name, "input-template.pddl"), mapping_file, path.join(ANON_DIR, problem_name, "anon-input-template.pddl"))
            anonymize_file(path.join(INPUT_DIR, problem_name, "input-obs.dat"), mapping_file, path.join(ANON_DIR, problem_name, "anon-input-obs.dat"))
            print(f"Anonymized {problem_name}")

        except Exception as e:
            print(f"Error anonymizing {problem_name}: {e}")


if __name__ == "__main__":
    #anonymize_input()
    deanonymize_domains()

