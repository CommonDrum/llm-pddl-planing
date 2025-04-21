import json
import os

from compare_domains import compare_pddl_domains

INPUT_DIR = "data/input"
ANON_PROCESSED_DIR = "data/anonymized"
OUTPUT_DIR = "data/output"

all_results = {}

problems_dataset = sorted(os.listdir(INPUT_DIR))

problem_counter = 0

for problem in problems_dataset:
    problem_counter += 1
    if problem_counter > 100:
        break

    domain = os.path.join(INPUT_DIR, problem, "domain.pddl")
    generated_domains = [f for f in os.listdir(os.path.join(OUTPUT_DIR, problem)) if f.endswith(".pddl")]
    
    for generated_domain in generated_domains:
        if generated_domain.startswith("anon"):
            continue

        secondary_domain = os.path.join(OUTPUT_DIR, problem, generated_domain)

        comparison_results = compare_pddl_domains(domain, secondary_domain)
        print(comparison_results)

        if problem not in all_results:
            all_results[problem] = {}

        all_results[problem][generated_domain] = comparison_results
        

with open("all_results.json", "w") as f:
    json.dump(all_results, f, indent=4)


ORIGINAL_DOMAINS_PATH = "data/input/"
GENERATED_DOMAINS_PATH = "data/output/"

# {problem_name: {file_name: data}}
problems = {}


for problem in os.listdir(ORIGINAL_DOMAINS_PATH):
    problems[problem] = {}

if comparison_results:
    save_results_to_json(comparison_results, "comparison_results.json")
