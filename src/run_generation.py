from generation import *
import os
import sys
from pathlib import Path
from anonymization.mappings_translation import anonymize_file, deanonymize_file
import logging
from dotenv import load_dotenv


logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')
logging.getLogger().setLevel(logging.INFO)
logging.getLogger("generation").setLevel(logging.INFO)

load_dotenv()
PROCESSED_DIR = os.getenv("PROCESSED_DIR")
ANON_DIR = os.getenv("ANON_DIR")
OUTPUT_DIR = os.getenv("OUTPUT_DIR")


TEMPLATE_FILE_NAME = os.getenv("TEMPLATE_FILE_NAME")
ACTION_TRACE_FILE_NAME = os.getenv("ACTION_TRACE_FILE_NAME")
DOMAIN_FILE_NAME = os.getenv("DOMAIN_FILE_NAME")

generator = DomainGenerator()

generator.change_model(os.getenv("MODEL"))
generator.change_prompt(os.getenv("PROMPT"))

prompt = generator.get_prompt_name()
model = generator.get_model_name()

problems_dataset = sorted(os.listdir(PROCESSED_DIR))

def generate_domains():
    for problem_name in problems_dataset:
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
            with open(os.path.join(ANON_DIR, problem_name, "anon-obs.dat"), "r") as f:
                obs = f.read()
            with open(os.path.join(ANON_DIR, problem_name, "anon-template.pddl"), "r") as f:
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


        logging.info(f"Generating domains for {model} with prompt {prompt}.")
        generate_domains()
