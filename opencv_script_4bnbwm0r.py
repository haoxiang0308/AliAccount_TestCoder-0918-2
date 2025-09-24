import cv2
import numpy as np
import os
import random
import string

# Simulate loading an image
print("Simulating loading an image in the new script.")

# Generate another random filename for the next run
random_filename = f"opencv_script_{''.join(random.choices(string.ascii_lowercase + string.digits, k=8))}.py"
print(f"Next script will be saved as: {random_filename}')
