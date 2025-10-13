import cv2
import numpy as np
import os

# Load an image from file
# For this example, we'll create a simple synthetic image if a file isn't found.
image_path = 'example.jpg' # You can replace this with the path to your image
if os.path.exists(image_path):
    image = cv2.imread(image_path)
    if image is None:
        print(f"Could not load image from {image_path}. Creating a synthetic one instead.")
        create_synthetic = True
    else:
        create_synthetic = False
else:
    print(f"Image file {image_path} not found. Creating a synthetic one instead.")
    create_synthetic = True

if create_synthetic:
    # Create a simple synthetic image (a red square on a black background)
    image = 255 * np.ones((300, 300, 3), dtype=np.uint8) # White background
    cv2.rectangle(image, (50, 50), (250, 250), (0, 0, 255), -1) # Red square



# Save the image to a new file with a random name
import random
import string
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.jpg'
cv2.imwrite(random_name, image)
print(f"Image saved as {random_name}")
