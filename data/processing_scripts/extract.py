
import os
import tarfile
from pathlib import Path

def extract_tar_bz2(source_file, destination_path):
    """
    Extract a single tar.bz2 file to destination path
    """
    try:
        with tarfile.open(source_file, 'r:bz2') as tar:
            # Get the name of the file without both .tar.bz2 extensions
            base_name = source_file.name.replace('.tar.bz2', '')
            # Create specific directory for this extraction
            specific_dest = destination_path / base_name
            specific_dest.mkdir(parents=True, exist_ok=True)
            
            tar.extractall(path=specific_dest)
            print(f"Successfully extracted {source_file.name} to {specific_dest}")
    except Exception as e:
        print(f"Error extracting {source_file}: {str(e)}")

def process_task_folders():
    """
    Process all task folders and their compressed files
    """
    # Base directories
    dataset_base = Path("dataset")
    processed_base = Path("processed")
    
    try:
        # Iterate through all task folders
        for task_folder in dataset_base.iterdir():
            if not task_folder.is_dir():
                continue

            hundred_folder = task_folder / "100"
            if not hundred_folder.exists():
                print(f"Skipping {task_folder.name}: '100' subdirectory not found")
                continue

            print(f"\nProcessing task folder: {task_folder.name}")

            # Create corresponding directory in processed folder
            processed_task_folder = processed_base / task_folder.name
            processed_task_folder.mkdir(parents=True, exist_ok=True)

            # Process each .tar.bz2 file in the 100 folder
            for compressed_file in hundred_folder.glob("*.tar.bz2"):
                extract_tar_bz2(compressed_file, processed_task_folder)

    except Exception as e:
        print(f"An error occurred while processing folders: {str(e)}")

def main():
    print("Starting extraction process...")
    process_task_folders()
    print("\nExtraction process completed!")

if __name__ == "__main__":
    main()

