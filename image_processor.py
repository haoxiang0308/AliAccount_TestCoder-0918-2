import cv2
import numpy as np
import os
import sys

def process_image(image_path):
    """Loads an image, displays it, and saves it to a new file."""
    # Load the image
    img = cv2.imread(image_path)

    # Check if image is loaded successfully
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        sys.exit()

    # Display the image
    cv2.imshow('Loaded Image', img)
    cv2.waitKey(0) # Wait for a key press
    cv2.destroyAllWindows() # Close the window

    # Generate a random filename for the output
    base_name = os.path.splitext(os.path.basename(image_path))[0]
    output_path = f"{base_name}_processed.png"

    # Save the image
    success = cv2.imwrite(output_path, img)
    if success:
        print(f"Image saved successfully as {output_path}")
    else:
        print(f"Failed to save image as {output_path}")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python image_processor.py <path_to_image>")
        sys.exit()
    image_path = sys.argv[1]
    process_image(image_path)
