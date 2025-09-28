import cv2
import numpy as np
import os

# Load an image from file.
# For demonstration, we'll create a simple image if a specific file isn't found.
image_path = 'example_image.jpg' # You can change this to your image path
if os.path.exists(image_path):
    image = cv2.imread(image_path)
    print(f"Image loaded from {image_path}")
else:
    # Create a sample image (a red square on a black background)
    print(f"Image file '{image_path}' not found. Creating a sample image...")
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    cv2.rectangle(image, (50, 50), (250, 250), (0, 0, 255), -1)  # Red square

# Display the image in a window named 'Image Display'
cv2.imshow('Image Display', image)

# Wait for a key press indefinitely
cv2.waitKey(0)

# Destroy all windows created by cv2
cv2.destroyAllWindows()

# Save the image (original or created) to a new file with a random name
import random
import string

random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
cv2.imwrite(random_filename, image)
print(f"Image saved as {random_filename}")
