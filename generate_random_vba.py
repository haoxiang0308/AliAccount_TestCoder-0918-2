import random
import string
import os
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.vba"

def copy_vba_with_random_name(source_file):
    """Copy the VBA file with a random name"""
    random_filename = generate_random_vba_filename()
    destination_path = os.path.join("/workspace", random_filename)
    
    # Copy the source file to the destination with the random name
    shutil.copy2(source_file, destination_path)
    print(f"VBA macro saved to: {destination_path}")
    return destination_path

# Source file path
source_path = "/workspace/format_excel_macro.vba"

# Generate a copy with random name
random_vba_path = copy_vba_with_random_name(source_path)