import cv2
import numpy as np
import os

# Load an image from file
image_path = 'sample_image.jpg' # This path needs to exist or be handled
if os.path.exists(image_path):
    img = cv2.imread(image_path)

    # Check if image is loaded successfully
    if img is not None:
        # Display the image in a window
        cv2.imshow('Loaded Image', img)
        cv2.waitKey(0) # Wait for a key press
        cv2.destroyAllWindows() # Close the window

        # Save the image to a new file with a random name
        random_filename = f"random_output_{np.random.randint(10000, 99999)}.jpg"
        cv2.imwrite(random_filename, img)
        print(f"Image saved as {random_filename}")
    else:
        print("Error: Could not load image. Check the file path.")
else:
    print(f"Error: Image file '{image_path}' does not exist.")