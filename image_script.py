import cv2
import numpy as np
import os

# Load an image from file
# Replace 'path_to_image.jpg' with the actual path to your image
image_path = 'path_to_image.jpg'
image = cv2.imread(image_path)

# Check if image is loaded successfully
if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press and close the window
    cv2.waitKey(0)
    cv2.destroyAllWindows()

    # Save the loaded image to a new file with a random name
    # Generate a random name for the new file
    import random
    import string
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    output_path = f"{random_name}.jpg" # Using .jpg as the output format
    
    # Save the image
    success = cv2.imwrite(output_path, image)
    
    if success:
        print(f"Image successfully saved as {output_path}")
    else:
        print("Failed to save the image.")
