# PDDL Domain Analysis Tools

This suite of tools enables detailed analysis of PDDL domain files by comparing generated domains against baseline domains. The tools provide structured data output for analysis, visualization, and evaluation of domain generation quality.

## Tools Overview

### 1. `compare_actions.py` - Core Comparison Tool

Performs detailed comparisons between two PDDL domain files by analyzing actions and their components.

**Features:**
- Case-insensitive comparison of PDDL elements
- Detailed breakdown of similarity for parameters, preconditions, and effects
- Support for markdown-formatted PDDL files (like those produced by LLMs)
- Structured data output in JSON format
- Human-readable reports option

**Usage:**
```bash
python3 src/compare_actions.py baseline.pddl comparison.pddl [--output report.json] [--format json|text] [--summary]
```

**Parameters:**
- `baseline.pddl`: Reference PDDL domain file
- `comparison.pddl`: Generated domain file to compare
- `--output/-o`: Output file path (default: stdout)
- `--format/-f`: Output format ('json' or 'text', default: 'text')
- `--summary/-s`: Include only summary metrics in JSON output

**Output Structure:**
The JSON output includes:
- Overall metrics (action coverage, matching actions, etc.)
- Missing and extra actions
- Detailed comparison for each action (parameters, preconditions, effects)
- Similarity scores at different levels

### 2. `analyze.py` - Batch Analysis Tool

Processes multiple domain files and generates comparison data for each one against its baseline counterpart.

**Features:**
- Recursively finds all generated domains in the output directory
- Matches with corresponding baseline domains in the processed directory
- Generates JSON data files for each comparison
- Creates an overall summary with aggregate statistics

**Usage:**
```bash
python3 src/analyze.py [--processed PROCESSED_DIR] [--output OUTPUT_DIR] [--results RESULTS_DIR]
```

**Parameters:**
- `--processed/-p`: Directory containing baseline domains (default: 'data/processed')
- `--output/-o`: Directory containing generated domains (default: 'data/output')
- `--results/-r`: Directory to save analysis results (default: 'data/analysis')

**Directory Structure:**
- Input directory structure: `/output/problemname/domain-file.pddl`
- Reference directory structure: `/processed/problemname/any-subfolder/domain.pddl`
- Results structure: `/analysis/problemname/domain-file.json`

### 3. `report.py` - Report Generator

Creates a comprehensive markdown report from analysis results.

**Features:**
- Generates human-readable markdown report
- Includes domain-by-domain breakdowns
- Provides summary statistics and comparisons
- Highlights best and worst performing domains

**Usage:**
```bash
python3 src/report.py [--input ANALYSIS_DIR] [--output REPORT_FILE]
```

**Parameters:**
- `--input/-i`: Directory containing analysis results (default: 'data/analysis')
- `--output/-o`: Output file for the report (default: 'data/analysis/report.md')

## Data Structure

The analysis tools use a structured data model:

1. **ElementComparison**: Metrics for a specific element type (parameters, preconditions, effects)
   - Similarity percentage
   - Match counts
   - Lists of unique, missing, and extra elements

2. **ActionComparison**: Metrics for a single action
   - Overall similarity score
   - Element comparisons for parameters, preconditions, and effects
   - Original action definitions

3. **ComparisonResults**: Root data structure
   - Overall metrics (coverage, counts)
   - Lists of missing and extra actions
   - Detailed action comparisons
   - Metadata (file names, timestamp)

## Workflow Example

1. Compare individual domains:
   ```bash
   python3 src/compare_actions.py data/processed/blocks-world/block-words_p01_hyp-0_full/domain.pddl data/output/blocks-world/deepseekV3-v1.pddl --format json --output results.json
   ```

2. Run batch analysis on all domains:
   ```bash
   python3 src/analyze.py
   ```

3. Generate a report:
   ```bash
   python3 src/report.py
   ```

## Metrics Explained

- **Action Coverage**: Percentage of baseline actions found in the generated domain
- **Action Similarity**: How similar the matched actions are in content
- **Parameter Similarity**: Similarity of action parameters (variables and types)
- **Precondition Similarity**: Similarity of action preconditions
- **Effect Similarity**: Similarity of action effects

## Programmatic Usage

The tools can also be imported and used programmatically:

```python
from src.compare_actions import compare_pddl_files

# Compare two domains
results = compare_pddl_files(
    baseline_file='baseline.pddl',
    comparison_file='generated.pddl',
    output_file='results.json',
    output_format='json'
)

# Access metrics
coverage = results.action_coverage
similarity = results.get_summary()['avg_action_similarity']
```