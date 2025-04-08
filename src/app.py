from generation import *
import os
import sys
from pathlib import Path

from anonymization.anonymize import anonymize_file, deanonymize_file

PROCESSED_DIR = "data/anonymized"
OUTPUT_DIR = "data/output"

generator = DomainGenerator()
fm = FileManager(PROCESSED_DIR,OUTPUT_DIR)


prompt = generator.get_prompt_name()
model = generator.get_model_name()

problems_dataset = sorted(os.listdir(PROCESSED_DIR))

# Anon version
for problem_name in problems_dataset:
    try:
        with open(os.path.join(PROCESSED_DIR, problem_name, "anon-input-obs.dat"), "r") as f:
            obs = f.read()
        with open(os.path.join(PROCESSED_DIR, problem_name, "anon-input-template.pddl"), "r") as f:
            template = f.read()

        output = generator.generate(obs, template)

        print(output)

        file_name = f"anon-{output.model_name}-{output.prompt}.pddl"
        with open(os.path.join(OUTPUT_DIR, problem_name, file_name), "w") as f:
            f.write(output.answer)
    except Exception as e:
        print(f"Error processing {problem_name}: {str(e)}")
        continue
