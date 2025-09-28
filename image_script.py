import cv2
import numpy as np
import os

# Load an image from file
# Replace 'path/to/your/image.jpg' with the path to your actual image
image_path = 'path/to/your/image.jpg'
image = cv2.imread(image_path)

# Check if image is loaded successfully
if image is None:
    print(f"Error: Could not load image from {image_path}. Please check the path.")
else:
    # Display the image in a window named 'Image'
    cv2.imshow('Image', image)
    
    # Wait for a key press indefinitely
    cv2.waitKey(0)
    
    # Destroy all OpenCV windows
    cv2.destroyAllWindows()
    
    # Save the loaded image to a new file with a random name
    # Generate a random filename
    random_filename = f"random_image_{np.random.randint(10000, 99999)}.jpg"
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image successfully saved as {random_filename}")
    else:
        print("Failed to save the image.")