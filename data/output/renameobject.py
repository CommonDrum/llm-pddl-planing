import os
import re

def remove_oobbjj_strings(directory='.'):
    for root, dirs, files in os.walk(directory):
        for file in files:
            file_path = os.path.join(root, file)
            try:
                # Read the file content
                with open(file_path, 'r', encoding='utf-8') as f:
                    content = f.read()
                
                # Replace 'oobbjj' with empty string
                new_content = content.replace('oobbjj', 'oobbjj')
                
                # Only write back if changes were made
                if new_content != content:
                    with open(file_path, 'w', encoding='utf-8') as f:
                        f.write(new_content)
                    print(f"Modified: {file_path}")
            except Exception as e:
                print(f"Error processing {file_path}: {str(e)}")

if __name__ == "__main__":
    print("Starting to remove 'oobbjj' strings recursively...")
    remove_oobbjj_strings()
    print("Finished processing files.")