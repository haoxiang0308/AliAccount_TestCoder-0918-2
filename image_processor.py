import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename(ext=".jpg"):
    """Generate a random filename with the given extension."""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"image_{timestamp}_{random_string}{ext}"

def process_image(image_path):
    """Load, display (if possible), and save an image with a random name."""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Original image shape: {img.shape}")
    
    # Check if we're in a headless environment before attempting to display
    import os
    if os.getenv('DISPLAY') is None:
        # We're in a headless environment
        print("Running in headless environment - skipping image display")
    else:
        # Try to display the image
        try:
            cv2.imshow('Original Image', img)
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            print("Image displayed successfully")
        except cv2.error as e:
            print(f"Could not display image: {e}")
    
    # Generate a random filename
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save the image")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python image_processor.py <path_to_image>")
        sys.exit(1)
    
    image_path = sys.argv[1]
    process_image(image_path)