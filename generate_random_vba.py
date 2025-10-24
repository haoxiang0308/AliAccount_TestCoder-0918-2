import os
import random
import string
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random string of letters and numbers
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"macro_{random_part}_{timestamp}.vba"
    return filename

def copy_macro_to_random_vba():
    """Copy the Excel formatting macro to a randomly named .vba file"""
    source_file = "format_excel_sheet.bas"
    random_filename = generate_random_vba_filename()
    
    # Read the content of the source file
    with open(source_file, 'r') as f:
        macro_content = f.read()
    
    # Write to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(macro_content)
    
    print(f"VBA macro saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    if os.path.exists("format_excel_sheet.bas"):
        random_vba_file = copy_macro_to_random_vba()
        print(f"Successfully created {random_vba_file} with Excel formatting macro.")
    else:
        print("Source file format_excel_sheet.bas not found!")