import cv2
import numpy as np
import os

# Load an image from file.
# For demonstration, we'll create a simple image if a file isn't provided.
# You can replace this with cv2.imread('path_to_your_image.jpg')
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 128, 0]  # Fill with orange color

# Display the image in a window named 'Image'
cv2.imshow('Image', image)

# Wait for a key press indefinitely
cv2.waitKey(0)

# Destroy all OpenCV windows
cv2.destroyAllWindows()

# Save the script itself to a randomly named .py file
import random
import string

def generate_random_filename():
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

# Get the current script's content (this file)
script_content = '''import cv2
import numpy as np
import os

# Load an image from file.
# For demonstration, we'll create a simple image if a file isn't provided.
# You can replace this with cv2.imread('path_to_your_image.jpg')
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 128, 0]  # Fill with orange color

# Display the image in a window named 'Image'
cv2.imshow('Image', image)

# Wait for a key press indefinitely
cv2.waitKey(0)

# Destroy all OpenCV windows
cv2.destroyAllWindows()

# Save the script itself to a randomly named .py file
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
