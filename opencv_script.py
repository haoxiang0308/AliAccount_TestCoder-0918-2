import cv2
import numpy as np
import os

# Load an image from file
# Using a placeholder path. In a real scenario, you might pass this as an argument or use a known image.
image_path = 'input_image.jpg' # This file does not necessarily need to exist for the script creation.
if os.path.exists(image_path):
    image = cv2.imread(image_path)
    if image is not None:
        # Display the image in a window named 'Image'
        cv2.imshow('Image', image)
        
        # Wait for a key press indefinitely
        cv2.waitKey(0)
        
        # Destroy all OpenCV windows
        cv2.destroyAllWindows()
        
        # Save the loaded image to a new file with a random name
        import random
        import string
        random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
        cv2.imwrite(random_name, image)
        print(f"Image saved as {random_name}")
    else:
        print("Error: Could not load image. Check the file path.")
else:
    print(f"Error: File '{image_path}' not found.")