import random
import string
import os
import shutil

# Read the content of the google_test.py file
with open('/workspace/google_test.py', 'r') as f:
    content = f.read()

# Generate a random filename
random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"test_{random_chars}.py"

# Save the content to the new file
with open(f'/workspace/{filename}', 'w') as f:
    f.write(content)

print(f"Saved Selenium test to {filename}")