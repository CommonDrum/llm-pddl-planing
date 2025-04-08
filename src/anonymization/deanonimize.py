## Take in the anonymous .pddl file and json mapping and return deanonimized version of the file
import os
import sys
from .anonymize import deanonymize_file

def deanonymize_pddl_files(input_dir, mapping_dir, output_dir):
    """
    Deanonymize all PDDL files in the input directory using mappings from the mapping directory
    
    Args:
        input_dir: Directory containing anonymized PDDL files
        mapping_dir: Directory containing mapping files
        output_dir: Directory to save deanonymized files
    """
    # Create output directory if it doesn't exist
    os.makedirs(output_dir, exist_ok=True)
    
    # Get all input directories (problem types)
    problem_types = [d for d in os.listdir(input_dir) if os.path.isdir(os.path.join(input_dir, d))]
    
    for problem_type in problem_types:
        input_problem_dir = os.path.join(input_dir, problem_type)
        output_problem_dir = os.path.join(output_dir, problem_type)
        os.makedirs(output_problem_dir, exist_ok=True)
        
        # Get the mapping file for this problem type
        mapping_file = os.path.join(mapping_dir, problem_type, f"mapping-{problem_type}.json")
        
        if not os.path.exists(mapping_file):
            print(f"No mapping file found for {problem_type}, skipping")
            continue
        
        # Process each PDDL file in the problem directory
        for filename in os.listdir(input_problem_dir):
            if filename.endswith(".pddl"):
                input_file = os.path.join(input_problem_dir, filename)
                output_file = os.path.join(output_problem_dir, f"deanon-{filename}")
                
                try:
                    deanonymize_file(input_file, mapping_file, output_file)
                    print(f"Deanonymized {input_file} -> {output_file}")
                except Exception as e:
                    print(f"Error deanonymizing {input_file}: {str(e)}")

if __name__ == "__main__":
    # Example usage
    if len(sys.argv) != 4:
        print("Usage: python deanonimize.py input_dir mapping_dir output_dir")
        sys.exit(1)
    
    input_dir = sys.argv[1]
    mapping_dir = sys.argv[2]
    output_dir = sys.argv[3]
    
    deanonymize_pddl_files(input_dir, mapping_dir, output_dir)