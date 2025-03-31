# PDDL Action Comparison Tool: Case-Sensitivity Fix

## Issue Description

The PDDL action comparison tool was previously using case-sensitive matching for action names, which led to inaccurate analysis results. Actions like "UNLOAD-TRUCK" and "unload-truck" were considered different actions, even though they represent the same functionality in PDDL domains.

This issue caused several problems:
1. Domains with different casing conventions showed artificially low coverage
2. Actions were incorrectly reported as missing when they were present with different casing
3. Actions were reported as extra when they were duplicates with different casing

## Implementation Details

The solution implemented makes action name matching case-insensitive while preserving the original names in the output for readability and traceability.

### Code Changes

1. **Case-insensitive action mapping:**
```python
# Original (case-sensitive)
baseline_map = {action['name']: action for action in baseline_actions}
comparison_map = {action['name']: action for action in comparison_actions}

# New (case-insensitive)
baseline_map = {action['name'].lower(): action for action in baseline_actions}
comparison_map = {action['name'].lower(): action for action in comparison_actions}
```

2. **Preserve original names for reporting:**
```python
# Keep original name for display
original_name = baseline_action['name']
action_details[original_name] = ActionComparison(...)
```

3. **Handling missing and extra actions with original case:**
```python
# Get normalized keys for the differences
missing_action_keys = baseline_action_names.difference(comparison_action_names)
extra_action_keys = comparison_action_names.difference(baseline_action_names)

# Map back to original cased names for output
missing_actions = []
for action_key in missing_action_keys:
    missing_actions.append(baseline_map[action_key]['name'])

extra_actions = []
for action_key in extra_action_keys:
    extra_actions.append(comparison_map[action_key]['name'])
```

## Results

### Overall Improvements

| Metric | Before Fix | After Fix |
|--------|------------|-----------|
| Avg. Action Coverage | 57.14% | 91.16% |
| Domains with >50% Coverage | 10 | 13 |
| Domains with 0% Coverage | 4 | 0 |

### Domain-Specific Improvements

| Domain | Before Fix | After Fix |
|--------|------------|-----------|
| driverlog | 0.00% | 100.00% |
| depots | 0.00% | 100.00% |
| intrusion-detection | 0.00% | 66.67% |
| kitchen | 0.00% | 9.52% |

### Example: Driverlog Domain

Before the fix, the driverlog domain showed 0% coverage despite having all actions correctly implemented with different case. After the fix, it shows 100% coverage.

**Before Fix:**
```json
"driverlog": {
  "domain_count": 1,
  "domains": [
    {
      "action_coverage_percent": 0.0,
      "matching_actions": 0,
      "total_baseline_actions": 6,
      "total_comparison_actions": 6,
      "missing_action_count": 6,
      "extra_action_count": 6
    }
  ]
}
```

**After Fix:**
```json
"driverlog": {
  "domain_count": 1,
  "domains": [
    {
      "action_coverage_percent": 100.0,
      "matching_actions": 6,
      "total_baseline_actions": 6,
      "total_comparison_actions": 6,
      "missing_action_count": 0,
      "extra_action_count": 0
    }
  ]
}
```

## Technical Notes

1. The fix normalizes action names to lowercase for comparison purposes while preserving the original cases for display and reporting.

2. The case insensitivity is only applied to action names, not to parameters, preconditions, or effects.

3. This approach ensures backward compatibility with existing analysis results and doesn't change the actual comparison logic for parameters, preconditions, and effects.

4. The fix preserves the original case of action names in reports, making it easier to trace which actions are matched between domains.

## Future Considerations

1. Consider extending case insensitivity to other elements such as parameter names, predicates, and types.

2. Implement additional normalization for common variations in naming conventions (e.g., handling hyphens vs. underscores).

3. Add configuration options to enable/disable case sensitivity for different comparison elements.

4. Consider adding fuzzy matching for action names to handle minor variations in naming.