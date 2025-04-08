from generation import *
from core import *
import os
import sys
from pathlib import Path

from anonymization.anonymize import anonymize_file, deanonymize_file

PROCESSED_DIR = "data/input"
OUTPUT_DIR = "data/output"

generator = DomainGenerator()
fm = FileManager(PROCESSED_DIR,OUTPUT_DIR)


prompt = generator.get_prompt_name()
model = generator.get_model_name()

problems_dataset = sorted(os.listdir(PROCESSED_DIR))

for problem_name in problems_dataset:
    fm.add_all(problem_name)
    all_problems = fm.get_all()
    all_init_states = all_problems[0][0]
    all_actions = all_problems[0][1]


    output =generator.generate(all_actions, all_init_states)

    fm.save(output)
    fm.flush()

