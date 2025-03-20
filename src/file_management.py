import os
from typing import List, Tuple
from generation import Output

class FileManager:
    def __init__(self, data_dir: str, output_dir: str):
        self.data_dir = data_dir
        self.output_dir = output_dir
        self.added_folders: List[str] = []  
        self.loaded_data: List[Tuple[str, str]] = []  

    def flush(self):
        self.added_folders: List[str] = []  
        self.loaded_data: List[Tuple[str, str]] = []  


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

    def get(self) -> List[Tuple[str, str]]:
        """Read template.pddl and obs.dat for all added folders and store them"""

        self.loaded_data = []
        for rel_path in self.added_folders:
            folder = os.path.join(self.data_dir, rel_path)
            template = self._read_file(os.path.join(folder, "template.pddl"))
            obs = self._read_file(os.path.join(folder, "obs.dat"))
            self.loaded_data.append((template, obs))
        return self.loaded_data

    #TODO: Make this save to root of the problem Dir
    def save(self, output: Output):
        """Save the output and intermediate files to the mirrored output directory"""

        if not self.loaded_data:
            raise ValueError("No data loaded. Call `get()` first.")

        for rel_path, (template, obs) in zip(self.added_folders, self.loaded_data):
            output_folder = os.path.join(self.output_dir, rel_path)
            os.makedirs(output_folder, exist_ok=True)

            main_filename = f"{output.model_name}-{output.prompt}.pddl"
            main_output_path = os.path.join(output_folder, main_filename)
            with open(main_output_path, "w") as f:
                f.write(output.answer)

            template_output_path = os.path.join(output_folder, "template.pddl")
            obs_output_path = os.path.join(output_folder, "obs.dat")

            with open(template_output_path, "w") as f:
                f.write(template)
            with open(obs_output_path, "w") as f:
                f.write(obs)

    def _read_file(self, path: str) -> str:
        """Helper method to read a file's content"""
        with open(path, "r") as f:
            return f.read()
