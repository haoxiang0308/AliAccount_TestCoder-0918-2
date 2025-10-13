import cv2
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
