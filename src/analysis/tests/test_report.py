import os
import unittest
import tempfile
import json
import sys
import os.path

# Add the parent directory to the module search path
sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..')))

from src.analysis.report import generate_markdown_report, load_results

class TestReporting(unittest.TestCase):
    """Test the report generation functionality."""
    
    def test_load_results(self):
        """Test loading results from a JSON file."""
        # Create a temporary results file
        test_results = {
            "test-domain": {
                "domain_count": 1,
                "domains": [
                    {
                        "action_coverage_percent": 100.0,
                        "matching_actions": 5,
                        "total_baseline_actions": 5,
                        "total_comparison_actions": 5,
                        "missing_action_count": 0,
                        "extra_action_count": 0,
                        "avg_action_similarity": 80.0,
                        "avg_parameter_similarity": 90.0,
                        "avg_precondition_similarity": 70.0,
                        "avg_effect_similarity": 80.0,
                        "file": "test.pddl"
                    }
                ],
                "avg_coverage": 100.0,
                "avg_similarity": 80.0
            }
        }
        
        with tempfile.TemporaryDirectory() as temp_dir:
            results_file = os.path.join(temp_dir, 'overall_results.json')
            with open(results_file, 'w') as f:
                json.dump(test_results, f)
            
            # Load the results
            loaded_results = load_results(temp_dir)
            
            # Check the loaded results
            self.assertEqual(len(loaded_results), 1)
            self.assertIn("test-domain", loaded_results)
            self.assertEqual(loaded_results["test-domain"]["avg_coverage"], 100.0)
            self.assertEqual(loaded_results["test-domain"]["avg_similarity"], 80.0)
    
    def test_generate_markdown_report(self):
        """Test generating a markdown report from results."""
        # Create test results
        test_results = {
            "domain1": {
                "domain_count": 1,
                "domains": [
                    {
                        "action_coverage_percent": 100.0,
                        "matching_actions": 5,
                        "total_baseline_actions": 5,
                        "total_comparison_actions": 5,
                        "missing_action_count": 0,
                        "extra_action_count": 0,
                        "avg_action_similarity": 80.0,
                        "avg_parameter_similarity": 90.0,
                        "avg_precondition_similarity": 70.0,
                        "avg_effect_similarity": 80.0,
                        "file": "test1.pddl"
                    }
                ],
                "avg_coverage": 100.0,
                "avg_similarity": 80.0
            },
            "domain2": {
                "domain_count": 1,
                "domains": [
                    {
                        "action_coverage_percent": 50.0,
                        "matching_actions": 2,
                        "total_baseline_actions": 4,
                        "total_comparison_actions": 2,
                        "missing_action_count": 2,
                        "extra_action_count": 0,
                        "avg_action_similarity": 40.0,
                        "avg_parameter_similarity": 30.0,
                        "avg_precondition_similarity": 20.0,
                        "avg_effect_similarity": 70.0,
                        "file": "test2.pddl"
                    }
                ],
                "avg_coverage": 50.0,
                "avg_similarity": 40.0
            }
        }
        
        with tempfile.NamedTemporaryFile(mode='w', suffix='.md', delete=False) as f:
            report_path = f.name
        
        try:
            # Generate the report
            generate_markdown_report(test_results, report_path)
            
            # Check that the report file exists and has content
            self.assertTrue(os.path.exists(report_path))
            
            with open(report_path, 'r') as f:
                report_content = f.read()
                
            # Check basic content
            self.assertIn("# PDDL Domain Analysis Report", report_content)
            self.assertIn("domain1", report_content)
            self.assertIn("domain2", report_content)
            self.assertIn("100.00%", report_content)  # domain1 coverage
            self.assertIn("50.00%", report_content)   # domain2 coverage
            
        finally:
            # Clean up
            if os.path.exists(report_path):
                os.unlink(report_path)

if __name__ == '__main__':
    unittest.main()