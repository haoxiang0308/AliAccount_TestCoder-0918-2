import cv2
import numpy as np
import os
import random
import string

# Define the core image processing script content
script_content = '''import cv2
import numpy as np
import os

# Load an image from file
# For this example, we'll create a simple synthetic image if one doesn't exist.
image_path = 'example_image.jpg'
if os.path.exists(image_path):
    image = cv2.imread(image_path)
    print(f"Image loaded from {image_path}")
else:
    # Create a simple synthetic image (a red square on a black background)
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    cv2.rectangle(image, (50, 50), (250, 250), (0, 0, 255), -1)  # BGR for red
    print("Synthetic image created.")

# Display the image in a window
# Note: This will fail in headless environments.
try:
    cv2.imshow('Loaded Image', image)
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window
except cv2.error as e:
    print(f"Could not display image: {e}")
'''

# Generate a random filename and save the script
def generate_random_filename(ext='.py'):
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10)) + ext
    return random_name

random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Core image script saved to {random_filename}")

# Now, proceed with loading and potentially displaying the image in *this* script
# Load an image from file
# For this example, we'll create a simple synthetic image if one doesn't exist.
image_path = 'example_image.jpg'
if os.path.exists(image_path):
    image = cv2.imread(image_path)
    print(f"Image loaded from {image_path}")
else:
    # Create a simple synthetic image (a red square on a black background)
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    cv2.rectangle(image, (50, 50), (250, 250), (0, 0, 255), -1)  # BGR for red
    print("Synthetic image created.")

# Display the image in a window
# Note: This will fail in headless environments.
try:
    cv2.imshow('Loaded Image', image)
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the window
except cv2.error as e:
    print(f"Could not display image in main script: {e}")
