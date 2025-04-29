import os
import sys


target_string = "```"  # The string to search for in the files


def remove_lines_with_backticks(start_directory="data/output"):
    """

    Args:
        start_directory (str): The path to the directory to start searching from.
                                Defaults to the current directory.
    """
    print(f"Starting search in: {os.path.abspath(start_directory)}")

    for dirpath, dirnames, filenames in os.walk(start_directory):
        for filename in filenames:
            filepath = os.path.join(dirpath, filename)

            # Skip binary files or special files if necessary (optional, adds complexity)
            # For this simple script, we'll attempt to process all files identified by os.walk

            try:
                # Read the file content
                with open(filepath, 'r', encoding='utf-8') as f:
                    lines = f.readlines()

                # Filter out lines containing the target string
                # Use a flag to check if any lines were actually removed
                modified = False
                filtered_lines = []
                for line in lines:
                    if target_string in line:
                        modified = True
                    else:
                        filtered_lines.append(line)

                # If any lines were removed, write the content back
                if modified:
                    print(f"Processing: {filepath} - Removing lines...")
                    with open(filepath, 'w', encoding='utf-8') as f:
                        f.writelines(filtered_lines)
                    print(f"Finished: {filepath} - Lines removed.")
                # else:
                    # print(f"No lines with '{target_string}' found in: {filepath}")

            except FileNotFoundError:
                print(f"Error: File not found - {filepath}")
            except PermissionError:
                print(f"Error: Permission denied - {filepath}")
            except UnicodeDecodeError:
                # Handle files that are not utf-8 encoded text files
                print(f"Skipping (decoding error): {filepath}")
            except IOError as e:
                print(f"Error processing file {filepath}: {e}")
            except Exception as e:
                print(f"An unexpected error occurred with file {filepath}: {e}")

if __name__ == "__main__":
    # Get start directory from command line arguments, or use current directory
    if len(sys.argv) > 1:
        start_dir = sys.argv[1]
        if not os.path.isdir(start_dir):
            print(f"Error: Directory not found - {start_dir}")
            sys.exit(1)
    else:
        start_dir = "." # Current directory

    # Confirm with the user before proceeding (optional but recommended)
    print("\nWARNING: This script will modify files recursively in the specified directory.")
    confirm = input("Type 'yes' to proceed or anything else to cancel: ")

    if confirm.lower() == 'yes':
        remove_lines_with_backticks(start_dir)
        print("\nScript finished.")
    else:
        print("\nOperation cancelled by user.")
