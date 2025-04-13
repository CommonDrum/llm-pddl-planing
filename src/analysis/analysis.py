import json
import os

from compare_domains import perform_comparison, save_results_to_json

domain1_path = os.path.join(os.path.dirname(__file__), "domain1.pddl")
domain2_path = os.path.join(os.path.dirname(__file__), "domain2.pddl")



comparison_results = perform_comparison(domain1_path, domain2_path)

if comparison_results:
    save_results_to_json(comparison_results, "comparison_results.json")
