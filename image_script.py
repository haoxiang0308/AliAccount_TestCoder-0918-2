import cv2
import numpy as np
import os

# Load an image from file (replace 'path_to_image.jpg' with your actual image path)
# For this example, we'll create a simple synthetic image
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 0, 0]  # Blue color in BGR format



# Save the image to a file with a random name
random_filename = f"random_image_{np.random.randint(10000, 99999)}.jpg"
cv2.imwrite(random_filename, image)
print(f"Image saved as {random_filename}")
