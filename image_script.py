import cv2
import numpy as np
import os

# Load an image from the local directory or provide a path
image_path = 'sample_image.jpg' # Replace with your image path if needed
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}. Please check the path.")
    # Create a simple colored image for demonstration if loading fails
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [255, 100, 0] # Fill with orange color

# Display the image in a window
cv2.imshow('Loaded Image', image)
cv2.waitKey(0) # Wait for a key press
cv2.destroyAllWindows() # Close the window

# Save the image to a new file with a random name
random_filename = f"output_{np.random.randint(10000, 99999)}.jpg"
cv2.imwrite(random_filename, image)
print(f"Image saved as {random_filename}")
