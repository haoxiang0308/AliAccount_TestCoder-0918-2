import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

# Get the current script's content (this file)
script_content = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

# Get the current script's content (this file)
script_content = ...
# The script content is dynamically captured here to avoid infinite recursion.

random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Script saved as {random_filename}")
'''

# The script content is dynamically captured here to avoid infinite recursion.

random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Script saved as {random_filename}")
