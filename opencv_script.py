import cv2
import numpy as np
import os

# Load an image from file
image_path = 'image.jpg'
image = cv2.imread(image_path)

# Check if image is loaded successfully
if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    print(f"Image loaded successfully with shape: {image.shape}")

    # Display the image in a window
    cv2.imshow('Loaded Image', image)

    # Wait for a key press and close the window
    print("Press any key on the image window to close it and save the script.")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

    # Save the script with a random name
    import random
    import string
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    print(f"Saving script to {random_name}")
    with open(random_name, 'w') as f:
        f.write('# This script was generated automatically\\n')
        f.write('# It loads, displays, and interacts with an image using OpenCV\\n\\n')
        f.write('import cv2\\n\\n')
        f.write(f'image = cv2.imread(\'{image_path}\')\\n')
        f.write('if image is not None:\\n')
        f.write('    cv2.imshow(\"Loaded Image\", image)\\n')
        f.write('    cv2.waitKey(0)\\n')
        f.write('    cv2.destroyAllWindows()\\n')
        f.write('else:\\n')
        f.write(f'    print("Failed to load {image_path}")\\n')

    print(f"Script saved as {random_name}")