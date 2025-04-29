from generation import *
import os
import sys
from pathlib import Path
from anonymization.mappings_translation import anonymize_file, deanonymize_file
import logging


logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')
logging.getLogger().setLevel(logging.INFO)
logging.getLogger("generation").setLevel(logging.INFO)

PROCESSED_DIR = "data/construction"
ANON_PROCESSED_DIR = "data/anonymized/construction"
OUTPUT_DIR = "data/output/construction"

TEMPLATE_FILE_NAME = "template.pddl"
ACTION_TRACE_FILE_NAME = "obs.dat"
DOMAIN_FILE_NAME = "domain.pddl"

generator = DomainGenerator()

generator.change_model("claude-3-5-sonnet")
#generator.change_model("gemini-2.5-pro-preview-03-25")
generator.change_prompt("v3")

prompt = generator.get_prompt_name()
model = generator.get_model_name()

problems_dataset = sorted(os.listdir(PROCESSED_DIR))

def generate_domains():
    count = 0
    for problem_name in problems_dataset:
        if count == 0 :
            count += 1
            continue
        try:
            with open(os.path.join(PROCESSED_DIR, problem_name, ACTION_TRACE_FILE_NAME), "r") as f:
                obs = f.read()
            with open(os.path.join(PROCESSED_DIR, problem_name, TEMPLATE_FILE_NAME), "r") as f:
                template = f.read()

            output = generator.generate(obs, template)
            logging.info(f"Generated domain for {problem_name} with model {model} and prompt {prompt}.")
            file_name = f"{output.model_name}-{output.prompt}.pddl"
            with open(os.path.join(OUTPUT_DIR, problem_name, file_name), "w") as f:
                f.write(output.answer)
        except Exception as e:
            print(f"Error processing {problem_name}: {str(e)}")
            continue

def generate_anonymized_domains():
    for problem_name in problems_dataset:
        try:
            with open(os.path.join(ANON_PROCESSED_DIR, problem_name, "anon-obs.dat"), "r") as f:
                obs = f.read()
            with open(os.path.join(ANON_PROCESSED_DIR, problem_name, "anon-template.pddl"), "r") as f:
                template = f.read()

            output = generator.generate(obs, template)
            logging.info(f"Generated anonymized domain for {problem_name} with model {model} and prompt {prompt}.")

            file_name = f"anon-{output.model_name}-{output.prompt}.pddl"
            with open(os.path.join(OUTPUT_DIR, problem_name, file_name), "w") as f:
                f.write(output.answer)
        except Exception as e:
            print(f"Error processing {problem_name}: {str(e)}")
            continue


if __name__ == "__main__":
    generators = [
        DomainGenerator(model="claude-3-5-sonnet", prompt="v3"),
        DomainGenerator(model="gemini-2.5-pro-preview-03-25", prompt="v3"),
        DomainGenerator(model="DeepseekV3", prompt="v4"),
    ]
    for generator in generators:
    print("Generating Domains for: ", model, " with prompt: ", prompt)
    generate_domains()
    print("Generating Anonymized Domains for: ", model, " with prompt: ", prompt)
    #generate_anonymized_domains()
    print("--------------------------------")
