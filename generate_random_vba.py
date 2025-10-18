import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"format_macro_{random_string}.vba"

def main():
    # Source file with the VBA macro
    source_file = "format_excel_macro.bas"
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    
    # Copy the source file to the new random filename
    shutil.copy(source_file, random_filename)
    
    print(f"VBA macro saved to: {random_filename}")
    
    return random_filename

if __name__ == "__main__":
    main()