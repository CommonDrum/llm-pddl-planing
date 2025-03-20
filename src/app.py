from generation import *
from file_management import *
import os
import sys
from pathlib import Path

PROCESSED_DIR = "data/processed"
OUTPUT_DIR = "data/output"

generator = DomainGenerator()
fm = FileManager(PROCESSED_DIR,OUTPUT_DIR)


prompt = generator.get_prompt_name()
model = generator.get_model_name()

problems_dataset = sorted(os.listdir(PROCESSED_DIR))

for problem_name in problems_dataset:
    fm.add_all(problem_name)
    all_problems = fm.get()
    all_init_states = ""
    all_actions = ""

    #THIS shoud be in the method
    for init_state, actions in all_problems:
        all_init_states += init_state + "\n"
        all_actions += actions + "\n"

    output = generator.generate(all_actions, all_init_states)

    fm.save(output)
    fm.flush()

