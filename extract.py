import os

def iterate_directories(path='.'):
    for root, dirs, files in os.walk(path):
        print(f'Root: {root}')
        for dir_name in dirs:
            print(f'Directory: {dir_name}')
        for file_name in files:
            print(f'File: {file_name}')

if __name__ == "__main__":
    iterate_directories()