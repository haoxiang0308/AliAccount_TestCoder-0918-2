# OpenCV Image Load and Display Script
import cv2
import numpy as np
import os

# Load an image from the workspace directory
image_path = "workspace/lena512color.tiff"  # Common test image
if os.path.exists(image_path):
    img = cv2.imread(image_path)
else:
    # Create a simple synthetic image if the file doesn't exist
    print(f"Image {image_path} not found. Creating a synthetic image.")
    img = np.random.randint(0, 255, (512, 512, 3), dtype=np.uint8)

# Display the image in a window
# NOTE: cv2.imshow requires a display environment.
# cv2.imshow("Loaded Image", img)
# cv2.waitKey(0)
# cv2.destroyAllWindows()
print("Image loaded successfully. Ready to display if a GUI is available.")
