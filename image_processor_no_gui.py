import cv2
import numpy as np
import os
import random
import string

# Load an image from file.
# For demonstration, we'll create a simple image if a specific file isn't found.
image_path = 'example_image.jpg' # You can change this to your image path
if os.path.exists(image_path):
    image = cv2.imread(image_path)
    print(f"Image loaded from {image_path}")
else:
    # Create a sample image (a red square on a green background)
    print(f"Image file '{image_path}' not found. Creating a sample image...")
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square

# Generate a random filename
random_filename = 'processed_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.jpg'

# Save the image (original or created) to the new file
cv2.imwrite(random_filename, image)
print(f"Image saved as {random_filename}")
