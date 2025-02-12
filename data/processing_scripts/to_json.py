import os
import json

def create_json_data(processed_dir):
    """
    Creates a JSON file containing the data from the processed files.

    Args:
        processed_dir: The path to the directory containing the processed data.
    """

    data = {}
    for problem_folder in os.listdir(processed_dir):
        problem_path = os.path.join(processed_dir, problem_folder)
        if os.path.isdir(problem_path):
            data[problem_folder] = {}
            for subdir in ["hypothesis", "observations", "real_hypothesis"]:
                subdir_path = os.path.join(problem_path, subdir)
                if os.path.isdir(subdir_path):
                    data[problem_folder][subdir] = {}
                    for file in os.listdir(subdir_path):
                        file_path = os.path.join(subdir_path, file)
                        try:
                            with open(file_path, "r", encoding="utf-8") as f:
                                data[problem_folder][subdir][file] = f.readlines()
                        except UnicodeDecodeError:
                            try:
                                with open(file_path, "r", encoding="latin-1") as f:
                                    data[problem_folder][subdir][file] = f.readlines()
                            except UnicodeDecodeError:
                                print(f"Could not decode file {file_path} using UTF-8 or Latin-1 encoding.")

    with open("data.json", "w") as f:
        json.dump(data, f, indent=4)

if __name__ == "__main__":
    processed_dir = "Processed" 
    create_json_data(processed_dir)

# This code is ai generated