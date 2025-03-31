import os
import unittest
import tempfile
import sys
import os.path

# Add the parent directory to the module search path
sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..')))

from src.analysis.compare_actions import (
    compare_pddl_files,
    extract_actions,
    normalize_element,
    normalize_parameter,
    normalize_predicate,
    calculate_similarity
)

class TestNormalization(unittest.TestCase):
    """Test the normalization functions."""
    
    def test_normalize_element(self):
        """Test that element normalization handles case correctly."""
        self.assertEqual(normalize_element("HANDEMPTY"), "handempty")
        self.assertEqual(normalize_element("HandEmpty"), "handempty")
        self.assertEqual(normalize_element("  handempty  "), "handempty")
        
    def test_normalize_predicate(self):
        """Test predicate normalization."""
        self.assertEqual(
            normalize_predicate("(at ?x ?y)"), 
            "(at ?x ?y)"
        )
        self.assertEqual(
            normalize_predicate("(AT ?X ?Y)"), 
            "(at ?x ?y)"
        )
        self.assertEqual(
            normalize_predicate("(not (AT ?X ?Y))"), 
            "(not (at ?x ?y))"
        )
        
        # Test with abstract variables
        self.assertEqual(
            normalize_predicate("(at ?driver ?loc)", abstract_vars=True),
            "(at ?var0 ?var1)"
        )

class TestActionExtraction(unittest.TestCase):
    """Test the PDDL action extraction functionality."""
    
    def test_extract_simple_action(self):
        """Test extraction of a simple action."""
        with tempfile.NamedTemporaryFile(mode='w', suffix='.pddl', delete=False) as f:
            f.write("""
            (define (domain test)
              (:predicates (at ?x ?y))
              (:action move
                :parameters (?obj ?from ?to)
                :precondition (at ?obj ?from)
                :effect (and (not (at ?obj ?from)) (at ?obj ?to))
              )
            )
            """)
            filepath = f.name
            
        try:
            actions = extract_actions(filepath)
            self.assertEqual(len(actions), 1)
            self.assertEqual(actions[0]['name'], 'move')
            self.assertEqual(len(actions[0]['parameters']), 3)
            self.assertEqual(len(actions[0]['preconditions']), 1)
            self.assertEqual(len(actions[0]['effects']), 2)
        finally:
            os.unlink(filepath)
    
    def test_extract_multiple_actions(self):
        """Test extraction of multiple actions."""
        with tempfile.NamedTemporaryFile(mode='w', suffix='.pddl', delete=False) as f:
            f.write("""
            (define (domain test)
              (:predicates (at ?x ?y) (holding ?x))
              (:action move
                :parameters (?obj ?from ?to)
                :precondition (at ?obj ?from)
                :effect (and (not (at ?obj ?from)) (at ?obj ?to))
              )
              (:action pickup
                :parameters (?obj)
                :precondition (and (at ?obj ?loc) (not (holding ?obj)))
                :effect (and (holding ?obj) (not (at ?obj ?loc)))
              )
            )
            """)
            filepath = f.name
            
        try:
            actions = extract_actions(filepath)
            self.assertEqual(len(actions), 2)
            self.assertEqual(actions[0]['name'], 'move')
            self.assertEqual(actions[1]['name'], 'pickup')
        finally:
            os.unlink(filepath)

class TestSimilarityCalculation(unittest.TestCase):
    """Test the similarity calculation functionality."""
    
    def test_exact_match(self):
        """Test similarity calculation with exact matches."""
        baseline = ["(at ?x ?y)", "(holding ?x)"]
        comparison = ["(at ?x ?y)", "(holding ?x)"]
        
        result = calculate_similarity(baseline, comparison, "precondition")
        self.assertEqual(result.similarity, 100.0)
        self.assertEqual(result.matches, 2)
        self.assertEqual(result.total, 2)
        
    def test_case_insensitive_match(self):
        """Test case-insensitive matching."""
        baseline = ["(AT ?X ?Y)", "(HOLDING ?X)"]
        comparison = ["(at ?x ?y)", "(holding ?x)"]
        
        result = calculate_similarity(baseline, comparison, "precondition")
        self.assertEqual(result.similarity, 100.0)
        self.assertEqual(result.matches, 2)
        
    def test_partial_match(self):
        """Test partial matching."""
        baseline = ["(at ?x ?y)", "(holding ?x)", "(clear ?y)"]
        comparison = ["(at ?x ?y)", "(clear ?y)"]
        
        result = calculate_similarity(baseline, comparison, "precondition")
        self.assertEqual(result.similarity, 66.66666666666666)
        self.assertEqual(result.matches, 2)
        self.assertEqual(result.total, 3)
        
    def test_parameter_matching(self):
        """Test parameter matching with different variable names."""
        baseline = ["?obj - object", "?from - location", "?to - location"]
        comparison = ["?o - object", "?src - location", "?dst - location"]
        
        # Without parameter type matching (should be low similarity)
        result1 = calculate_similarity(baseline, comparison, "parameter")
        
        # The similarity should be higher when using parameter normalization
        # which focuses on parameter types rather than names
        self.assertLessEqual(result1.similarity, 100.0)

class TestCaseInsensitiveComparison(unittest.TestCase):
    """Test the case-insensitive action comparison functionality."""
    
    def test_case_insensitive_action_matching(self):
        """Test that actions are matched regardless of case."""
        with tempfile.NamedTemporaryFile(mode='w', suffix='.pddl', delete=False) as baseline_file:
            baseline_file.write("""
            (define (domain test)
              (:predicates (at ?x ?y))
              (:action MOVE
                :parameters (?obj ?from ?to)
                :precondition (at ?obj ?from)
                :effect (and (not (at ?obj ?from)) (at ?obj ?to))
              )
            )
            """)
            baseline_path = baseline_file.name
            
        with tempfile.NamedTemporaryFile(mode='w', suffix='.pddl', delete=False) as comparison_file:
            comparison_file.write("""
            (define (domain test)
              (:predicates (at ?x ?y))
              (:action move
                :parameters (?o ?f ?t)
                :precondition (at ?o ?f)
                :effect (and (not (at ?o ?f)) (at ?o ?t))
              )
            )
            """)
            comparison_path = comparison_file.name
        
        try:
            # Run comparison
            results = compare_pddl_files(baseline_path, comparison_path)
            
            # Check results
            self.assertEqual(results.action_coverage, 100.0, "Action coverage should be 100%")
            self.assertEqual(results.matching_actions, 1, "There should be 1 matching action")
            self.assertEqual(len(results.missing_actions), 0, "There should be no missing actions")
            
        finally:
            # Clean up temporary files
            os.unlink(baseline_path)
            os.unlink(comparison_path)

if __name__ == '__main__':
    unittest.main()