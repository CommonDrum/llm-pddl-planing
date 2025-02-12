import os
import tarfile
import shutil

def process_data(data_dir, processed_dir):
    """
    Processes the data in the given directory and organizes it into a new structure.

    Args:
        data_dir: The path to the original data directory.
        processed_dir: The path to the directory where processed data will be stored.
    """

    for problem_folder in os.listdir(data_dir):
        problem_path = os.path.join(data_dir, problem_folder)
        if os.path.isdir(problem_path):
            # Create problem directory in processed_dir
            processed_problem_dir = os.path.join(processed_dir, problem_folder)
            os.makedirs(processed_problem_dir, exist_ok=True)

            # Create subdirectories for hypothesis, observations, and real_hypothesis
            os.makedirs(os.path.join(processed_problem_dir, "hypothesis"), exist_ok=True)
            os.makedirs(os.path.join(processed_problem_dir, "observations"), exist_ok=True)
            os.makedirs(os.path.join(processed_problem_dir, "real_hypothesis"), exist_ok=True)

            file_counter = 1  # Initialize file counter for each problem

            for numbered_folder in os.listdir(problem_path):
                numbered_path = os.path.join(problem_path, numbered_folder)
                if os.path.isdir(numbered_path):
                    for compressed_file in os.listdir(numbered_path):
                        if compressed_file.endswith(".tar.bz2"):
                            compressed_path = os.path.join(numbered_path, compressed_file)
                            with tarfile.open(compressed_path, "r:bz2") as tar:
                                members = tar.getmembers()
                                # Assuming hyps.dat, obs.dat, and real_hyp.dat are always present
                                hyps_member = next((m for m in members if m.name.endswith("hyps.dat")), None)
                                obs_member = next((m for m in members if m.name.endswith("obs.dat")), None)
                                real_hyp_member = next((m for m in members if m.name.endswith("real_hyp.dat")), None)

                                if hyps_member and obs_member and real_hyp_member:
                                    # Extract and rename files with numbering
                                    hyps_file = tar.extractfile(hyps_member)
                                    obs_file = tar.extractfile(obs_member)
                                    real_hyp_file = tar.extractfile(real_hyp_member)

                                    hyps_dest = os.path.join(processed_problem_dir, "hypothesis", f"{numbered_folder}-{file_counter}.txt")
                                    obs_dest = os.path.join(processed_problem_dir, "observations", f"{numbered_folder}-{file_counter}.txt")
                                    real_hyp_dest = os.path.join(processed_problem_dir, "real_hypothesis", f"{numbered_folder}-{file_counter}.txt")

                                    with open(hyps_dest, "wb") as f_hyps, \
                                         open(obs_dest, "wb") as f_obs, \
                                         open(real_hyp_dest, "wb") as f_real_hyp:
                                        shutil.copyfileobj(hyps_file, f_hyps)
                                        shutil.copyfileobj(obs_file, f_obs)
                                        shutil.copyfileobj(real_hyp_file, f_real_hyp)

                                    file_counter += 1

if __name__ == "__main__":
    data_dir = "Data"
    processed_dir = "Processed"
    process_data(data_dir, processed_dir)


# This code is ai generated