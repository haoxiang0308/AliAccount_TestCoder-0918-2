import cv2
import numpy as np
import os

# Simulate loading an image (as the actual loading/displaying is skipped due to no GUI)
print("Simulating loading an image.")

# Generate a random filename for the Python script
import random
import string
random_filename = f"opencv_script_{''.join(random.choices(string.ascii_lowercase + string.digits, k=8))}.py"

# Define the content for the new script, focusing on the core task without GUI
script_content = f'''import cv2
import numpy as np
import os
import random
import string

# Simulate loading an image
print("Simulating loading an image in the new script.")

# Generate another random filename for the next run
random_filename = f"opencv_script_{{''.join(random.choices(string.ascii_lowercase + string.digits, k=8))}}.py"
print(f"Next script will be saved as: {{random_filename}}')
'''

with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Script saved as {random_filename}")
