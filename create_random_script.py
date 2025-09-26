import os
import tempfile

# Read the original script content
with open('/workspace/api_script_template.py', 'r') as f:
    script_content = f.read()

# Generate a random filename in the temp directory
random_filename = os.path.join(tempfile.gettempdir(), next(tempfile._get_candidate_names()) + '.py')

# Write the content to the new random file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Script copied to randomly named file: {random_filename}")