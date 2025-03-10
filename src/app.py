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

def collect_files_for_problem(problem_dir):
    all_actions = []
    all_templates = []
    
    for solution_name in sorted(os.listdir(problem_dir)):
        solution_dir = os.path.join(problem_dir, solution_name)
        if os.path.isdir(solution_dir):
            obs_file = os.path.join(solution_dir, "obs.dat")
            template_file = os.path.join(solution_dir, "template.pddl")
            
            if os.path.exists(obs_file) and os.path.exists(template_file):
                with open(obs_file, 'r') as f:
                    all_actions.append(f.read())
                with open(template_file, 'r') as f:
                    all_templates.append(f.read())
    
    return "\n\n".join(all_actions), "\n\n".join(all_templates)

def process_consolidated(problem_dir, model_name="deepseekV3"):
    problem_name = os.path.basename(problem_dir)
    output_path = os.path.join(OUTPUT_DIR, problem_name)
    os.makedirs(output_path, exist_ok=True)
    
    all_actions, all_templates = collect_files_for_problem(problem_dir)
    
    # Write consolidated files to temporary location
    temp_actions_file = os.path.join(output_path, "consolidated_actions.dat")
    temp_template_file = os.path.join(output_path, "consolidated_template.pddl")
    
    with open(temp_actions_file, 'w') as f:
        f.write(all_actions)
    with open(temp_template_file, 'w') as f:
        f.write(all_templates)
    
    # Generate domain from consolidated files
    generator.generate(temp_actions_file, temp_template_file, output_path)
    
    # Clean up temporary files
    os.remove(temp_actions_file)
    os.remove(temp_template_file)
    
    print(f"Processed consolidated problem: {problem_name}")

def main():
    Path(OUTPUT_DIR).mkdir(parents=True, exist_ok=True)
    
    model_name = "deepseekV3"
    consolidated_mode = False
    
    # Parse arguments
    for arg in sys.argv[1:]:
        if arg == "--consolidated":
            consolidated_mode = True
        else:
            model_name = arg
    
    print(f"Using model: {model_name}")
    if consolidated_mode:
        print("Running in consolidated mode")
    
    problems_dataset = sorted(os.listdir(PROCESSED_DIR))
    for problem_name in problems_dataset:
        problem_dir = os.path.join(PROCESSED_DIR, problem_name)
        print(f"Starting: {problem_name}")
        
        if os.path.isdir(problem_dir):
            if consolidated_mode:
                try:
                    process_consolidated(problem_dir, model_name)
                except Exception as e:
                    print(f"Error processing consolidated {problem_name}: {str(e)}")
            else:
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
