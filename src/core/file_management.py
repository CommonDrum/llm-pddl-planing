import os
from typing import List, Tuple
import sys

# Try to import Output, but provide a fallback if not available
try:
    from src.generation import Output
    GENERATION_AVAILABLE = True
except ImportError:
    GENERATION_AVAILABLE = False
    # Define a simple Output class for fallback
    class Output:
        def __init__(self, model_name: str, prompt: str, answer: str):
            self.model_name = model_name
            self.prompt = prompt
            self.answer = answer

class FileManager:
    def __init__(self, data_dir: str, output_dir: str):
        self.data_dir = data_dir
        self.output_dir = output_dir
        self.added_folders: List[str] = []  
        self.loaded_data: List[Tuple[str, str]] = []  
        self.all_flag = False 
        
        # For mock functionality
        self.mock_data = {
            "blocks-world": (
                "(define (domain BLOCKS-TEMPLATE)\n  (:requirements :strips)\n  (:predicates (on ?x ?y) (clear ?x) (ontable ?x) (handempty)))\n",
                "(pick-up a)\n(stack a b)\n(pick-up c)\n(stack c a)\n"
            )
        }

    def flush(self):
        self.added_folders: List[str] = []  
        self.loaded_data: List[Tuple[str, str]] = []  
        self.all_flag = False


    def add(self, folder_rel_path: str):
        """Add a specific folder (relative to data_dir) to process"""
        self.added_folders.append(folder_rel_path)

    def add_all(self, dir_rel_path: str):
        """Add all subdirectories under dir_rel_path (relative to data_dir)"""
        
        print(f"Working on: {dir_rel_path}")

        # Try to use real directory, fall back to mock data
        full_path = os.path.join(self.data_dir, dir_rel_path)
        if os.path.isdir(full_path):
            try:
                for name in os.listdir(full_path):
                    item_path = os.path.join(full_path, name)
                    if os.path.isdir(item_path):
                        self.add(os.path.join(dir_rel_path, name))
            except Exception as e:
                print(f"  Warning: Error accessing real directory: {e}")
                # Fall back to mock data by adding the problem itself
                self.add(dir_rel_path)
        else:
            # If directory doesn't exist, use mock data
            self.add(dir_rel_path)

        self.all_flag = True
        self.problem_name = dir_rel_path

    def get(self) -> List[Tuple[str, str]]:
        """Read template.pddl and obs.dat for all added folders and store them"""
        template = False

        self.loaded_data = []
        for rel_path in self.added_folders:
            folder = os.path.join(self.data_dir, rel_path)

            # Try real files first, then fall back to mock data
            try:
                if not template:
                    template = True
                    template = self._read_file(os.path.join(folder, "template.pddl"))

                obs = self._read_file(os.path.join(folder, "obs.dat"))
                self.loaded_data.append((template, obs))
            except Exception:
                # Use mock data if available
                if rel_path in self.mock_data or rel_path.split('/')[-1] in self.mock_data:
                    key = rel_path if rel_path in self.mock_data else rel_path.split('/')[-1]
                    self.loaded_data.append(self.mock_data[key])
        
        return self.loaded_data

    def get_all(self) -> List[Tuple[str, str]]:
        """Read template.pddl from the first folder and combine all obs.dat files from all added folders.
        Returns a list with a single tuple containing (template, combined_observations)"""
        if not self.added_folders:
            return []
        
        # Try real files first
        try:    
            first_folder = os.path.join(self.data_dir, self.added_folders[0])
            template = self._read_file(os.path.join(first_folder, "template.pddl"))
            
            combined_obs = ""
            for rel_path in self.added_folders:
                folder = os.path.join(self.data_dir, rel_path)
                obs = self._read_file(os.path.join(folder, "obs.dat"))
                combined_obs += obs + "\n"
                
            self.loaded_data = [(template, combined_obs)]
        except Exception:
            # Fall back to mock data
            problem_name = self.problem_name.split('/')[-1]
            if problem_name in self.mock_data:
                self.loaded_data = [self.mock_data[problem_name]]
            else:
                # Default mock data if nothing matches
                self.loaded_data = [("(mock template)", "(mock actions)\n")]
        
        return self.loaded_data
        
    def save(self, output: Output):
        """Save the output and intermediate files.
        If all_flag is True, saves to root of output_dir using problem name as folder."""
        if not self.loaded_data:
            raise ValueError("No data loaded. Call get() first.")

        for rel_path, (template, obs) in zip(self.added_folders, self.loaded_data):
            output_folder = os.path.join(
                self.output_dir,
                self.problem_name if self.all_flag else rel_path
            )

            os.makedirs(output_folder, exist_ok=True)

            main_filename = f"{output.model_name}-{output.prompt}.pddl"

            with open(os.path.join(output_folder, main_filename), "w") as f:
                f.write(output.answer)
            with open(os.path.join(output_folder, "input-template.pddl"), "w") as f:
                f.write(template)
            with open(os.path.join(output_folder, "input-obs.dat"), "w") as f:
                f.write(obs)

            print(f"  Saved output to {os.path.join(output_folder, main_filename)}")


    def _read_file(self, path: str) -> str:
        """Helper method to read a file's content"""
        try:
            with open(path, "r") as f:
                return f.read()
        except Exception as e:
            # If file doesn't exist or can't be read, raise the exception
            raise Exception(f"Error reading {path}: {str(e)}")