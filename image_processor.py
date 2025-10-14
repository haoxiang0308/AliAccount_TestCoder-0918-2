import cv2
import numpy as np
import os

# Load an image from file
# Replace 'path/to/your/image.jpg' with the actual path to your image file
image_path = 'path/to/your/image.jpg'
image = cv2.imread(image_path)

# Check if image is loaded successfully
if image is None:
    print(f"Error: Could not load image from {image_path}")
    exit()

# Display the image in a window named 'Image'
cv2.imshow('Image', image)

# Wait for a key press and close the window
print("Press any key on the image window to close it and save the script.")
cv2.waitKey(0)
cv2.destroyAllWindows()

# This script is saved as image_processor.py
print(f"The script has been saved as {__file__}")
