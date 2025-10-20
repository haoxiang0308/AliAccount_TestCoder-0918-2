import os
import random
import string
import shutil

def generate_random_vba_filename():
    # Generate a random name for the VBA file
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.vba"

# Generate a random filename
random_filename = generate_random_vba_filename()
random_filepath = f"/workspace/{random_filename}"

# Copy the macro file to the new random name
shutil.copy("/workspace/format_excel_macro.bas", random_filepath)

print(f"VBA macro saved to: {random_filepath}")