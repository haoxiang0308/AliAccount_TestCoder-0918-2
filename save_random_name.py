import os
import random
import string

# Read the content of the API script
with open('/workspace/api_call_script.py', 'r') as source_file:
    script_content = source_file.read()

# Generate a random filename with .py extension
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
random_filename = f'/workspace/{random_name}'

# Write the content to the new file with random name
with open(random_filename, 'w') as target_file:
    target_file.write(script_content)

print(f"API script saved to randomly named file: {random_filename}")