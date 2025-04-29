import subprocess

# This is how you would go about running the analysis scripts in Python.

# Analysis
print("Running analysis...")
subprocess.run(["python", "src/analysis/analysis.py"])

# comparison
print("Running comparison...")
subprocess.run(["python", "src/analysis/comparison.py"])

# Statystics
print("Running statistics...")
subprocess.run(["python", "src/analysis/statistics.py"])
