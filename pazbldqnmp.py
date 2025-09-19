import cv2
import numpy as np
import os

# Create a sample image (blue square) if no image is available
def create_sample_image():
    # Create a 300x300 blue square
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:, :] = (255, 0, 0)  # BGR format - Blue color
    return img

# Load an image or create a sample one
try:
    # Try to load an existing image (you can replace 'image.jpg' with your image path)
    # img = cv2.imread('image.jpg')
    # For this example, we'll create a sample image
    img = create_sample_image()
    
    if img is None:
        print("Could not load image, creating a sample image")
        img = create_sample_image()
except Exception as e:
    print(f"Error loading image: {e}")
    print("Creating a sample image")
    img = create_sample_image()

# Display the image (only if display is available)
if os.environ.get('DISPLAY', '') != '':
    cv2.imshow('Image', img)
    # Wait for a key press and then close the window
    print("Press any key in the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
else:
    print("No display available. Skipping image display.")

# Save the image with a different name
output_filename = 'output_image.jpg'
cv2.imwrite(output_filename, img)
print(f"Image saved as {output_filename}")