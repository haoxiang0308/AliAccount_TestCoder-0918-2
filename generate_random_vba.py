import random
import string
import os

def generate_random_filename(extension=".vba"):
    """Generate a random filename with the given extension."""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}{extension}"

# Read the VBA macro content
with open('/workspace/format_excel_macro.bas', 'r') as file:
    macro_content = file.read()

# Generate a random filename
random_filename = generate_random_filename()

# Write the macro content to the randomly named file
random_filepath = os.path.join('/workspace', random_filename)
with open(random_filepath, 'w') as file:
    file.write(macro_content)

print(f"VBA macro saved to: {random_filepath}")