import json
import os
import logging
from pathlib import Path

from compare_domains import compare_pddl_domains
from nolib_parsing import compare_pddl_domains_simple

from dotenv import load_dotenv
load_dotenv()

# Set up logging
logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')

INPUT_DIR = os.getenv("INPUT_DIR")
ANON_PROCESSED_DIR = os.getenv("ANON_DIR")
OUTPUT_DIR = os.getenv("OUTPUT_DIR")

all_results = {}

try:
    problems_dataset = sorted(os.listdir(INPUT_DIR))
except FileNotFoundError:
    logging.error(f"Input directory {INPUT_DIR} not found")
    exit(1)
except PermissionError:
    logging.error(f"Permission denied when accessing {INPUT_DIR}")
    exit(1)

problem_counter = 0

for problem in problems_dataset:
    problem_counter += 1
    if problem_counter > 100:
        break

    try:
        domain = os.path.join(INPUT_DIR, problem, "domain.pddl")
        if not os.path.exists(domain):
            logging.warning(f"Domain file not found for problem {problem}")
            continue

        problem_output_dir = os.path.join(OUTPUT_DIR, problem)
        if not os.path.exists(problem_output_dir):
            logging.warning(f"Output directory not found for problem {problem}")
            continue

        generated_domains = [f for f in os.listdir(problem_output_dir) if f.endswith(".pddl")]

        for generated_domain in generated_domains:
            if generated_domain.startswith("anon"):
                continue

            secondary_domain = os.path.join(problem_output_dir, generated_domain)

            try:
                comparison_results = compare_pddl_domains(domain, secondary_domain)
                logging.info(f"Comparison results for {problem}/{generated_domain}: {comparison_results}")

                if problem not in all_results:
                    all_results[problem] = {}

                all_results[problem][generated_domain] = comparison_results
            except Exception as e:
                logging.error(f"Error comparing domains for {problem}/{generated_domain}: {str(e)}")
                continue

    except Exception as e:
        logging.error(f"Error processing problem {problem}: {str(e)}")
        continue

# Save results to file
try:
    with open("analysis_results.json", "w") as f:
        json.dump(all_results, f, indent=4)
    logging.info("Results successfully saved to analysis_results.json")
except Exception as e:
    logging.error(f"Error saving results to file: {str(e)}")
    exit(1)

