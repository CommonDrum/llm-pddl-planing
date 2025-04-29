import subprocess


# Analysis
print("Running analysis...")
subprocess.run(["python3", "src/analysis/analysis.py"])

# comparison
print("Running comparison...")
subprocess.run(["python3", "src/analysis/comparison.py"])

# Statystics
print("Running statistics...")
subprocess.run(["python3", "src/analysis/statistics.py"])
