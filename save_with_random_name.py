import random
import string
import os
import shutil

def generate_random_filename(length=10):
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(length))
    return f"{random_name}.py"

def main():
    # Source file path
    source_file = "/workspace/mongo_insert_script.py"
    
    # Generate random filename
    random_filename = generate_random_filename()
    destination_file = f"/workspace/{random_filename}"
    
    # Copy the file with the new random name
    shutil.copy(source_file, destination_file)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    main()