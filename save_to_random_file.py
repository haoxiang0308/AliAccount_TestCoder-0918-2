import random
import string
import os
import shutil

def generate_random_filename(extension=".py"):
    """Generate a random filename with the specified extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(15))
    return random_name + extension

# Generate a random filename
random_filename = generate_random_filename()
print(f"Random filename: {random_filename}")

# Copy the mongo script to the new randomly named file
source_file = "/workspace/mongo_insert_script.py"
destination_file = f"/workspace/{random_filename}"

shutil.copy(source_file, destination_file)
print(f"Script copied to: {destination_file}")

# Verify the file was created
if os.path.exists(destination_file):
    print(f"File {random_filename} successfully created!")
    
    # Display the content of the new file
    with open(destination_file, 'r') as f:
        content = f.read()
        print("\nContent of the new file:")
        print(content)
else:
    print("Error: File was not created.")