import json
import os
from compare_domains import perform_comparison, save_results_to_json


ORIGINAL_DOMAINS_PATH = "data/input/"
GENERATED_DOMAINS_PATH = "data/output/"

# {problem_name: {file_name: data}}
problems = {}


for problem in os.listdir(ORIGINAL_DOMAINS_PATH):
    problems[problem] = {}

if comparison_results:
    save_results_to_json(comparison_results, "comparison_results.json")
