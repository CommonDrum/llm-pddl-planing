from generation import *
import os
import sys
from pathlib import Path
from anonymization.mappings_translation import anonymize_file, deanonymize_file

PROCESSED_DIR = "data/input"
ANON_PROCESSED_DIR = "data/anonymized"
OUTPUT_DIR = "data/output"

generator = DomainGenerator()

generator.change_model("claude-3-5-sonnet")
#generator.change_model("gemini-2.5-pro-preview-03-25")
generator.change_prompt("v3")

prompt = generator.get_prompt_name()
model = generator.get_model_name()

problems_dataset = sorted(os.listdir(PROCESSED_DIR))

def generate_domains():
    for problem_name in problems_dataset:
        try:
            with open(os.path.join(PROCESSED_DIR, problem_name, "input-obs.dat"), "r") as f:
                obs = f.read()
            with open(os.path.join(PROCESSED_DIR, problem_name, "input-template.pddl"), "r") as f:
                template = f.read()

            output = generator.generate(obs, template)

            print(output)

            file_name = f"{output.model_name}-{output.prompt}.pddl"
            with open(os.path.join(OUTPUT_DIR, problem_name, file_name), "w") as f:
                f.write(output.answer)
        except Exception as e:
            print(f"Error processing {problem_name}: {str(e)}")
            continue

def generate_anonymized_domains():
    for problem_name in problems_dataset:
        try:
            with open(os.path.join(ANON_PROCESSED_DIR, problem_name, "anon-input-obs.dat"), "r") as f:
                obs = f.read()
            with open(os.path.join(ANON_PROCESSED_DIR, problem_name, "anon-input-template.pddl"), "r") as f:
                template = f.read()

            output = generator.generate(obs, template)

            print(output)

            file_name = f"anon-{output.model_name}-{output.prompt}.pddl"
            with open(os.path.join(OUTPUT_DIR, problem_name, file_name), "w") as f:
                f.write(output.answer)
        except Exception as e:
            print(f"Error processing {problem_name}: {str(e)}")
            continue


if __name__ == "__main__":
    print("Generating Domains for: ", model, " with prompt: ", prompt)
    #generate_domains()
    print("Generating Anonymized Domains for: ", model, " with prompt: ", prompt)
    generate_anonymized_domains()
    print("--------------------------------")
