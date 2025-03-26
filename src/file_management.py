import os
from typing import List, Tuple
from generation import Output

class FileManager:
    def __init__(self, data_dir: str, output_dir: str):
        self.data_dir = data_dir
        self.output_dir = output_dir
        self.added_folders: List[str] = []  
        self.loaded_data: List[Tuple[str, str]] = []  
        self.all_flag = False 

    def flush(self):
        self.added_folders: List[str] = []  
        self.loaded_data: List[Tuple[str, str]] = []  
        self.all_flag = False


    def add(self, folder_rel_path: str):
        """Add a specific folder (relative to data_dir) to process"""

        self.added_folders.append(folder_rel_path)

    def add_all(self, dir_rel_path: str):
        """Add all subdirectories under dir_rel_path (relative to data_dir)"""
        
        print("Working on:" + dir_rel_path)


        full_path = os.path.join(self.data_dir, dir_rel_path)
        for name in os.listdir(full_path):
            item_path = os.path.join(full_path, name)
            if os.path.isdir(item_path):
                self.add(os.path.join(dir_rel_path, name))

        self.all_flag = True
        self.problem_name = dir_rel_path

    def get(self) -> List[Tuple[str, str]]:
        """Read template.pddl and obs.dat for all added folders and store them"""
        template = False

        self.loaded_data = []
        for rel_path in self.added_folders:
            folder = os.path.join(self.data_dir, rel_path)

            if not template:
                template = True
                template = self._read_file(os.path.join(folder, "template.pddl"))

            obs = self._read_file(os.path.join(folder, "obs.dat"))
            self.loaded_data.append((template, obs))
        return self.loaded_data

    def get_all(self) -> List[Tuple[str, str]]:
        """Read template.pddl from the first folder and combine all obs.dat files from all added folders.
        Returns a list with a single tuple containing (template, combined_observations)"""
        if not self.added_folders:
            return []
            
        first_folder = os.path.join(self.data_dir, self.added_folders[0])
        template = self._read_file(os.path.join(first_folder, "template.pddl"))
        
        combined_obs = ""
        for rel_path in self.added_folders:
            folder = os.path.join(self.data_dir, rel_path)
            obs = self._read_file(os.path.join(folder, "obs.dat"))
            combined_obs += obs + "\n"
            
        self.loaded_data = [(template, combined_obs)]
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


    def _read_file(self, path: str) -> str:
        """Helper method to read a file's content"""
        with open(path, "r") as f:
            return f.read()
