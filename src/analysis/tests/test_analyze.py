import os
import unittest
import tempfile
import json
import shutil
import sys
import os.path

# Add the parent directory to the module search path
sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..')))

from src.analysis.analyze import find_baseline_domain, find_generated_domains, analyze_domains

class TestAnalysis(unittest.TestCase):
    """Test the domain analysis functionality."""
    
    def setUp(self):
        """Set up the test environment."""
        # Create temporary directories for testing
        self.temp_dir = tempfile.mkdtemp()
        self.processed_dir = os.path.join(self.temp_dir, 'processed')
        self.output_dir = os.path.join(self.temp_dir, 'output')
        self.results_dir = os.path.join(self.temp_dir, 'results')
        
        # Create directory structure
        os.makedirs(self.processed_dir, exist_ok=True)
        os.makedirs(self.output_dir, exist_ok=True)
        os.makedirs(self.results_dir, exist_ok=True)
        
        # Create a test domain structure
        self.test_domain = 'test-domain'
        self.test_subdomain = os.path.join(self.processed_dir, self.test_domain, 'test-p01')
        os.makedirs(self.test_subdomain, exist_ok=True)
        os.makedirs(os.path.join(self.output_dir, self.test_domain), exist_ok=True)
        
        # Create a baseline domain file
        self.baseline_domain = os.path.join(self.test_subdomain, 'domain.pddl')
        with open(self.baseline_domain, 'w') as f:
            f.write("""
            (define (domain test)
              (:predicates (at ?x ?y))
              (:action MOVE
                :parameters (?obj ?from ?to)
                :precondition (at ?obj ?from)
                :effect (and (not (at ?obj ?from)) (at ?obj ?to))
              )
            )
            """)
        
        # Create a generated domain file
        self.generated_domain = os.path.join(self.output_dir, self.test_domain, 'test-v1.pddl')
        with open(self.generated_domain, 'w') as f:
            f.write("""
            (define (domain test)
              (:predicates (at ?x ?y))
              (:action move
                :parameters (?o ?f ?t)
                :precondition (at ?o ?f)
                :effect (and (not (at ?o ?f)) (at ?o ?t))
              )
            )
            """)
        
        # Also create an input file (which should be ignored)
        with open(os.path.join(self.output_dir, self.test_domain, 'input-template.pddl'), 'w') as f:
            f.write("This is an input file and should be ignored")
    
    def tearDown(self):
        """Clean up the test environment."""
        shutil.rmtree(self.temp_dir)
    
    def test_find_baseline_domain(self):
        """Test finding the baseline domain file."""
        baseline = find_baseline_domain(self.test_domain, self.processed_dir)
        self.assertEqual(baseline, self.baseline_domain)
        
        # Test with non-existent domain
        baseline = find_baseline_domain('non-existent', self.processed_dir)
        self.assertIsNone(baseline)
    
    def test_find_generated_domains(self):
        """Test finding generated domain files."""
        domains = find_generated_domains(self.output_dir)
        self.assertIn(self.test_domain, domains)
        self.assertEqual(len(domains[self.test_domain]), 1)
        self.assertEqual(domains[self.test_domain][0], self.generated_domain)
    
    def test_analyze_domains(self):
        """Test the domain analysis functionality."""
        results = analyze_domains(self.processed_dir, self.output_dir, self.results_dir)
        
        # Check that results were generated
        self.assertIn(self.test_domain, results)
        self.assertEqual(results[self.test_domain]['domain_count'], 1)
        
        # Check that results file was created
        result_file = os.path.join(self.results_dir, 'overall_results.json')
        self.assertTrue(os.path.exists(result_file))
        
        # Check that domain-specific result file was created
        domain_result_file = os.path.join(self.results_dir, self.test_domain, 'test-v1.json')
        self.assertTrue(os.path.exists(domain_result_file))
        
        # Check content of domain-specific result file
        with open(domain_result_file, 'r') as f:
            domain_results = json.load(f)
            self.assertEqual(domain_results['action_coverage'], 100.0)
            self.assertEqual(domain_results['matching_actions'], 1)

if __name__ == '__main__':
    unittest.main()