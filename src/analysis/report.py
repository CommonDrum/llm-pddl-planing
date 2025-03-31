#!/usr/bin/env python3
"""
PDDL Analysis Report Generator
-----------------------------
This script generates a human-readable report from the analysis results.

Usage:
  python3 report.py [--input ANALYSIS_DIR] [--output REPORT_FILE]
  
The script will:
1. Read the overall results JSON file
2. Generate a markdown report with domain comparisons
3. Include visualizations and statistics
"""

import os
import sys
import json
import argparse
from typing import Dict, List, Any
from pathlib import Path

def load_results(analysis_dir: str) -> Dict:
    """
    Load analysis results from the overall results JSON file.
    
    Args:
        analysis_dir: Directory containing analysis results
        
    Returns:
        Dictionary with analysis results
    """
    overall_file = os.path.join(analysis_dir, 'overall_results.json')
    if not os.path.exists(overall_file):
        print(f"Error: Overall results file not found at {overall_file}")
        return {}
    
    with open(overall_file, 'r') as f:
        return json.load(f)

def generate_markdown_report(results: Dict, output_file: str) -> None:
    """
    Generate a markdown report from analysis results.
    
    Args:
        results: Dictionary with analysis results
        output_file: Path to save the markdown report
    """
    # Calculate overall statistics
    total_domains = sum(data['domain_count'] for data in results.values())
    domains_with_coverage = [d for domain in results.values() for d in domain['domains'] if d['action_coverage_percent'] > 0]
    avg_coverage = sum(d['action_coverage_percent'] for d in domains_with_coverage) / len(domains_with_coverage) if domains_with_coverage else 0
    avg_similarity = sum(d['avg_action_similarity'] for d in domains_with_coverage) / len(domains_with_coverage) if domains_with_coverage else 0
    
    # Sort domains by coverage
    sorted_domains = sorted(
        [(domain, data) for domain, data in results.items()],
        key=lambda x: x[1]['avg_coverage'],
        reverse=True
    )
    
    # Generate report header
    report = [
        "# PDDL Domain Analysis Report",
        "",
        "## Overview",
        "",
        f"Total domains analyzed: **{total_domains}**",
        f"Average action coverage: **{avg_coverage:.2f}%**",
        f"Average action similarity: **{avg_similarity:.2f}%**",
        "",
        "## Domain Summaries",
        "",
        "| Domain | Generated Domains | Avg Coverage | Avg Similarity |",
        "|--------|-------------------|--------------|----------------|"
    ]
    
    # Add domain summary rows
    for domain, data in sorted_domains:
        report.append(f"| {domain} | {data['domain_count']} | {data['avg_coverage']:.2f}% | {data['avg_similarity']:.2f}% |")
    
    # Add detailed domain sections
    report.append("")
    report.append("## Detailed Analysis")
    report.append("")
    
    for domain, data in sorted_domains:
        report.append(f"### {domain}")
        report.append("")
        
        # Add summary for this domain
        report.append(f"- Average action coverage: **{data['avg_coverage']:.2f}%**")
        report.append(f"- Average action similarity: **{data['avg_similarity']:.2f}%**")
        report.append("")
        
        # Add table of results for each generated domain
        report.append("| File | Action Coverage | Parameter Similarity | Precondition Similarity | Effect Similarity | Overall Similarity |")
        report.append("|------|----------------|----------------------|-------------------------|-------------------|-------------------|")
        
        for domain_data in data['domains']:
            report.append(
                f"| {domain_data['file']} | "
                f"{domain_data['action_coverage_percent']:.2f}% | "
                f"{domain_data['avg_parameter_similarity']:.2f}% | "
                f"{domain_data['avg_precondition_similarity']:.2f}% | "
                f"{domain_data['avg_effect_similarity']:.2f}% | "
                f"{domain_data['avg_action_similarity']:.2f}% |"
            )
        
        report.append("")
    
    # Add analysis insights
    report.append("## Analysis Insights")
    report.append("")
    
    # Calculate best and worst domains
    best_domain = max(sorted_domains, key=lambda x: x[1]['avg_coverage'])[0]
    worst_domain = min(sorted_domains, key=lambda x: x[1]['avg_coverage'])[0]
    
    report.append(f"### Best Performing Domain: {best_domain}")
    best_data = results[best_domain]
    report.append(f"- Action coverage: **{best_data['avg_coverage']:.2f}%**")
    report.append(f"- Action similarity: **{best_data['avg_similarity']:.2f}%**")
    report.append("")
    
    report.append(f"### Worst Performing Domain: {worst_domain}")
    worst_data = results[worst_domain]
    report.append(f"- Action coverage: **{worst_data['avg_coverage']:.2f}%**")
    report.append(f"- Action similarity: **{worst_data['avg_similarity']:.2f}%**")
    report.append("")
    
    # Add some general insights
    report.append("### General Observations")
    report.append("")
    coverage_threshold = 50
    high_coverage_domains = [domain for domain, data in results.items() if data['avg_coverage'] > coverage_threshold]
    low_coverage_domains = [domain for domain, data in results.items() if data['avg_coverage'] <= coverage_threshold]
    
    report.append(f"- {len(high_coverage_domains)} domains have action coverage greater than {coverage_threshold}%")
    report.append(f"- {len(low_coverage_domains)} domains have action coverage below {coverage_threshold}%")
    
    # Different similarity metrics
    param_avg = sum(d['avg_parameter_similarity'] for d in domains_with_coverage) / len(domains_with_coverage) if domains_with_coverage else 0
    precond_avg = sum(d['avg_precondition_similarity'] for d in domains_with_coverage) / len(domains_with_coverage) if domains_with_coverage else 0
    effect_avg = sum(d['avg_effect_similarity'] for d in domains_with_coverage) / len(domains_with_coverage) if domains_with_coverage else 0
    
    report.append(f"- Average parameter similarity across all domains: **{param_avg:.2f}%**")
    report.append(f"- Average precondition similarity across all domains: **{precond_avg:.2f}%**")
    report.append(f"- Average effect similarity across all domains: **{effect_avg:.2f}%**")
    
    # Write report to file
    with open(output_file, 'w') as f:
        f.write('\n'.join(report))
    
    print(f"Report generated at {output_file}")

def main():
    parser = argparse.ArgumentParser(description='Generate PDDL analysis report')
    parser.add_argument('--input', '-i', default='data/analysis',
                        help='Directory containing analysis results (default: data/analysis)')
    parser.add_argument('--output', '-o', default='data/analysis/report.md',
                        help='Output file for the report (default: data/analysis/report.md)')
    
    args = parser.parse_args()
    
    # Validate input directory
    if not os.path.exists(args.input):
        print(f"Error: Analysis directory {args.input} does not exist")
        return 1
    
    # Load results
    results = load_results(args.input)
    if not results:
        print("Error: No results found")
        return 1
    
    # Generate report
    generate_markdown_report(results, args.output)
    
    return 0

if __name__ == "__main__":
    sys.exit(main())