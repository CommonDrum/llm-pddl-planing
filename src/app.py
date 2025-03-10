from generation import *
import os
import sys
from pathlib import Path

PROCESSED_DIR = "data/processed"
OUTPUT_DIR = "data/output"
generator = DomainGenerator("deepseekV3")



def process_solution_directory(problem_dir, solution_dir, model_name="deepseekV3"):
    template_file = os.path.join(solution_dir, "template.pddl")
    obs_file = os.path.join(solution_dir, "obs.dat")
    
    problem_name = os.path.basename(problem_dir)
    solution_name = os.path.basename(solution_dir)
    output_path = os.path.join(OUTPUT_DIR, problem_name, solution_name)
    
    os.makedirs(output_path, exist_ok=True)
    
    generator.generate(obs_file, template_file, output_path)

def main():
    Path(OUTPUT_DIR).mkdir(parents=True, exist_ok=True)
    
    model_name = "deepseekV3"
    if len(sys.argv) > 1:
        model_name = sys.argv[1]
        print(f"Using model: {model_name}")
    problems_dataset =  sorted(os.listdir(PROCESSED_DIR))
    for problem_name in problems_dataset:
        problem_dir = os.path.join(PROCESSED_DIR, problem_name)
        print(f"Starting: {problem_name}")
        if os.path.isdir(problem_dir):
            for solution_name in sorted(os.listdir(problem_dir)):
                print(f"Looking at: {solution_name}")
                solution_dir = os.path.join(problem_dir, solution_name)
                if os.path.isdir(solution_dir):
                    try:
                        process_solution_directory(problem_dir, solution_dir, model_name)
                        print(f"Processed: {problem_name}/{solution_name}")
                    except Exception as e:
                        print(f"Error processing {problem_name}/{solution_name}: {str(e)}")

if __name__ == "__main__":
    main()
