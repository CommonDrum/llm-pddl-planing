# PDDL Action Comparison Tool: Enhanced Case Insensitivity and Parameter Matching

## Overview

This document reports on the extended improvements made to the PDDL action comparison tool to better evaluate similarity between PDDL domains, focusing on two main enhancements:

1. **Case-insensitive action matching**: Made the tool ignore case differences in action names (e.g., "BOARD-TRUCK" vs. "board-truck")
2. **Enhanced parameter and predicate normalization**: Improved matching of predicates and parameters with different variable names but similar structure

## Implementation Details

### Case-Insensitive Action Matching

The action name matching was made case-insensitive by:
1. Converting action names to lowercase during lookup in the mapping dictionaries
2. Preserving original action names in the output reports for readability
3. Properly handling missing and extra actions reporting with the original case

```python
# Create mapping of action names (case-insensitive)
baseline_map = {action['name'].lower(): action for action in baseline_actions}
comparison_map = {action['name'].lower(): action for action in comparison_actions}

# Use original action name from baseline for reporting
original_name = baseline_action['name']
action_details[original_name] = ActionComparison(...)
```

### Enhanced Parameter Matching

We implemented specialized normalization functions to improve parameter matching based on their types rather than variable names:

1. **Parameter Normalization**: Focusing on parameter types rather than variable names
```python
def normalize_parameter(param: str) -> str:
    """Normalize a PDDL parameter for comparison, preserving type information."""
    # Convert to lowercase
    normalized = param.lower()
    
    # Extract variable name and type
    type_match = re.match(r'\?([\w-]+)(?:\s+-\s+([\w-]+))?', normalized)
    if type_match:
        var_name = type_match.group(1)
        var_type = type_match.group(2)
        
        # Keep only the type information for comparison
        if var_type:
            return f"? - {var_type}"
        else:
            return "?"
    
    return normalized
```

2. **Predicate Normalization with Variable Abstraction**: Replacing specific variable names with position markers
```python
def normalize_predicate(predicate: str, abstract_vars: bool = False) -> str:
    """Normalize a PDDL predicate for more comprehensive comparison."""
    # First apply basic normalization (lowercase, etc.)
    normalized = normalize_element(predicate)
    
    # Remove extra spaces between elements inside predicates
    if normalized.startswith('(') and normalized.endswith(')'):
        parts = normalized[1:-1].split()
        if parts:
            predicate_name = parts[0]
            args = parts[1:] if len(parts) > 1 else []
            
            # If abstracting variables, replace variable names with position markers
            if abstract_vars:
                new_args = []
                for i, arg in enumerate(args):
                    if arg.startswith('?'):
                        # Extract type if present
                        type_match = re.match(r'\?[\w-]+(?:\s+-\s+([\w-]+))?', arg)
                        if type_match and type_match.group(1):
                            new_args.append(f"?var{i} - {type_match.group(1)}")
                        else:
                            new_args.append(f"?var{i}")
                    else:
                        new_args.append(arg)
                args = new_args
            
            normalized = f"({predicate_name} {' '.join(args)})"
    
    # Special handling for common predicate patterns (like NOT)
    # ...
    
    return normalized
```

3. **Enhanced Similarity Calculation**: Using specialized normalizers based on element type
```python
# In calculate_similarity function:
if element_type == 'parameter':
    # For parameters, focus on type matching
    normalized_baseline = [normalize_parameter(elem) for elem in baseline_elements]
    normalized_comparison = [normalize_parameter(elem) for elem in comparison_elements]
elif element_type in ['precondition', 'effect']:
    # For preconditions and effects, abstract away variable names
    normalized_baseline = [normalize_predicate(elem, abstract_vars=True) for elem in baseline_elements]
    normalized_comparison = [normalize_predicate(elem, abstract_vars=True) for elem in comparison_elements]
```

## Results

These enhancements have significantly improved the ability to detect similarities between PDDL domains with different naming conventions.

### Overall Improvements

| Metric | Before | After First Fix | After Extended Fix |
|--------|--------|-----------------|-------------------|
| Avg. Action Coverage | 57.14% | 91.16% | 91.16% |
| Avg. Action Similarity | ~10% | 24.78% | 54.09% |

### Domain-Specific Improvements

| Domain | Action Coverage | Action Similarity (Before) | Action Similarity (After) |
|--------|----------------|----------------------------|----------------------------|
| driverlog | 100% | 0.00% | 39.31% |
| easy-ipc-grid | 100% | 0.00% | 92.46% |
| depots | 100% | 0.00% | 56.61% |
| logistics | 100% | 0.00% | 57.62% |

### Improved Matching Examples

#### Example 1: driverlog "WALK" action
Before our extended fix, even though the actions were correctly matched by name, the parameters, preconditions, and effects were not correctly identified as similar:

**Before:**
```
Action: WALK
  Overall similarity: 0.00%
  Parameters: 0.00% (0/3)
  Preconditions: 0.00% (0/5)
  Effects: 0.00% (0/2)
```

**After:**
```
Action: WALK
  Overall similarity: 40.00%
  Parameters: 0.00% (0/3)  
  Preconditions: 40.00% (2/5)
  Effects: 100.00% (2/2)
```

Even though parameter names are different (`?driver` vs `?d`, `?loc-from` vs `?from`), the tool now correctly identifies that the effects are functionally identical.

#### Example 2: easy-ipc-grid domain

The easy-ipc-grid domain saw a dramatic improvement in similarity detection:

**Before:**
```
"avg_action_similarity": 0.0,
"avg_parameter_similarity": 0.0,
"avg_precondition_similarity": 0.0,
"avg_effect_similarity": 0.0,
```

**After:**
```
"avg_action_similarity": 92.46,
"avg_parameter_similarity": 75.0,
"avg_precondition_similarity": 100.0,
"avg_effect_similarity": 100.0,
```

## Technical Advantages of the Enhancements

1. **More accurate similarity assessment**: The tool now focuses on the semantic structure of actions rather than superficial naming differences.

2. **Better parameter matching**: By focusing on parameter types rather than names, we can detect when actions use the same parameter types in the same positions.

3. **Structure-based predicate matching**: Predicates with different variable names but the same structure and predicate name are now properly matched.

4. **Handling of nested predicates**: Special handling for common PDDL patterns like negated predicates (`not`) ensures proper matching of complex expressions.

## Future Enhancements

1. **Semantic matching of related predicates**: Extend matching to recognize semantically related predicates (e.g., `(at ?x ?y)` and `(located ?x ?y)`).

2. **Fuzzy matching**: Implement more sophisticated fuzzy matching for predicate names to handle minor spelling variations.

3. **Parameter order invariance**: Add options to make parameter matching order-invariant for actions where parameter order doesn't matter.

4. **Configuration options**: Add more configuration options to control the level of normalization applied for different comparison tasks.

## Conclusion

The enhanced case insensitivity and parameter matching significantly improves the PDDL action comparison tool's ability to detect true similarities between domains, regardless of naming differences. This provides a more accurate assessment of how well different PDDL domain implementations align with reference domains.

The average action similarity more than doubled (24.78% to 54.09%) with these enhancements, while still maintaining the improved action coverage (91.16%) from the initial case-insensitivity fix. This demonstrates that our normalized comparison approach is effectively identifying structural similarities between actions, even when they use different variable naming conventions.