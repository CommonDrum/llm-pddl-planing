#!/usr/bin/env python3
"""
PDDL Domain Analysis Tool
-------------------------
This script automates the analysis of PDDL domain files by comparing generated domains
against their original counterparts. It processes all output domains and generates
structured comparison data in JSON format.

Usage:
  python3 analyze.py [--output OUTPUT_DIR] [--input INPUT_DIR]
  
The script will:
1. Find all generated PDDL domains in the output directory
2. Match them with their corresponding baseline domains in the processed directory
3. Run comparison analysis on each pair
4. Generate JSON reports with the same filename structure
"""

import os
import sys
import json
import glob
import argparse
from pathlib import Path
from typing import Dict, List, Optional, Tuple
import re

# Import the comparison module
sys.path.append(os.path.dirname(os.path.abspath(__file__)))
from compare_actions import compare_pddl_files

def find_baseline_domain(problem_name: str, processed_dir: str) -> Optional[str]:
    """
    Find the baseline domain file for a given problem.
    
    Args:
        problem_name: Name of the problem domain (e.g., 'blocks-world')
        processed_dir: Base directory for processed domains
        
    Returns:
        Path to the baseline domain file or None if not found
    """
    # Look for any domain.pddl in any subfolder of the problem directory
    problem_dir = os.path.join(processed_dir, problem_name)
    if not os.path.exists(problem_dir):
        print(f"Warning: No processed directory found for problem {problem_name}")
        return None
    
    # Find first domain.pddl file in any subfolder
    for root, _, files in os.walk(problem_dir):
        if "domain.pddl" in files:
            return os.path.join(root, "domain.pddl")
    
    print(f"Warning: No domain.pddl found for problem {problem_name}")
    return None

def find_generated_domains(output_dir: str) -> Dict[str, List[str]]:
    """
    Find all generated domain files in the output directory.
    
    Args:
        output_dir: Base directory for output domains
        
    Returns:
        Dictionary mapping problem names to lists of generated domain files
    """
    domains_by_problem = {}
    
    # List all subdirectories (problem names) in the output directory
    for problem_dir in os.listdir(output_dir):
        problem_path = os.path.join(output_dir, problem_dir)
        
        # Skip if not a directory
        if not os.path.isdir(problem_path):
            continue
            
        # Skip 'blind' directory which contains templates
        if problem_dir == 'blind':
            continue
        
        # Find all PDDL files that are likely to be domain files
        # This includes files ending with .pddl except those that start with 'input-'
        domain_files = []
        for file in os.listdir(problem_path):
            if file.endswith('.pddl') and not file.startswith('input-'):
                domain_files.append(os.path.join(problem_path, file))
        
        if domain_files:
            domains_by_problem[problem_dir] = domain_files
    
    return domains_by_problem

def analyze_domains(processed_dir: str, output_dir: str, results_dir: str) -> Dict[str, Dict]:
    """
    Analyze all generated domains against their baseline counterparts.
    
    Args:
        processed_dir: Base directory for processed domains
        output_dir: Base directory for output domains
        results_dir: Directory to save analysis results
        
    Returns:
        Dictionary with summary metrics for all comparisons
    """
    # Create results directory if it doesn't exist
    os.makedirs(results_dir, exist_ok=True)
    
    # Find all generated domains
    domains_by_problem = find_generated_domains(output_dir)
    
    # Track aggregate results
    all_results = {}
    
    # Process each problem
    for problem_name, domain_files in domains_by_problem.items():
        print(f"Processing problem: {problem_name}")
        
        # Find baseline domain
        baseline_domain = find_baseline_domain(problem_name, processed_dir)
        if not baseline_domain:
            continue
        
        # Create problem results directory
        problem_results_dir = os.path.join(results_dir, problem_name)
        os.makedirs(problem_results_dir, exist_ok=True)
        
        # Compare each generated domain
        problem_results = []
        for domain_file in domain_files:
            domain_filename = os.path.basename(domain_file)
            print(f"  Comparing: {domain_filename}")
            
            # Prepare output file path (keep same name but change extension to .json)
            result_file = os.path.join(
                problem_results_dir, 
                os.path.splitext(domain_filename)[0] + '.json'
            )
            
            # Run comparison
            try:
                results = compare_pddl_files(
                    baseline_domain,
                    domain_file,
                    output_file=result_file
                )
                
                # Add to problem results
                summary = results.get_summary()
                summary['file'] = domain_filename
                problem_results.append(summary)
                
            except Exception as e:
                print(f"    Error comparing {domain_filename}: {str(e)}")
        
        # Store aggregated problem results
        if problem_results:
            all_results[problem_name] = {
                'domain_count': len(problem_results),
                'domains': problem_results,
                'avg_coverage': sum(r['action_coverage_percent'] for r in problem_results) / len(problem_results),
                'avg_similarity': sum(r['avg_action_similarity'] for r in problem_results) / len(problem_results)
            }
    
    # Save overall results
    overall_file = os.path.join(results_dir, 'overall_results.json')
    with open(overall_file, 'w') as f:
        json.dump(all_results, f, indent=2)
    
    print(f"\nAnalysis complete. Overall results saved to {overall_file}")
    return all_results

def main():
    parser = argparse.ArgumentParser(description='Analyze PDDL domain files')
    parser.add_argument('--processed', '-p', default='data/processed',
                        help='Directory containing processed domains (default: data/processed)')
    parser.add_argument('--output', '-o', default='data/output',
                        help='Directory containing output domains (default: data/output)')
    parser.add_argument('--results', '-r', default='data/analysis',
                        help='Directory to save analysis results (default: data/analysis)')
    
    args = parser.parse_args()
    
    # Validate directories
    if not os.path.exists(args.processed):
        print(f"Error: Processed directory {args.processed} does not exist")
        return 1
    
    if not os.path.exists(args.output):
        print(f"Error: Output directory {args.output} does not exist")
        return 1
    
    # Run analysis
    results = analyze_domains(args.processed, args.output, args.results)
    
    # Print summary
    print("\nSummary:")
    print(f"Analyzed {len(results)} problem domains")
    
    if results:
        total_domains = sum(data['domain_count'] for data in results.values())
        avg_coverage = sum(data['avg_coverage'] for data in results.values()) / len(results)
        avg_similarity = sum(data['avg_similarity'] for data in results.values()) / len(results)
        
        print(f"Total generated domains analyzed: {total_domains}")
        print(f"Average action coverage: {avg_coverage:.2f}%")
        print(f"Average action similarity: {avg_similarity:.2f}%")
    
    return 0

if __name__ == "__main__":
    sys.exit(main())