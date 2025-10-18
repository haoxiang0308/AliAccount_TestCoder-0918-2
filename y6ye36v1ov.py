import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return random_name + extension

def load_image(image_path):
    """Load an image using OpenCV."""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    print(f"Image loaded successfully from {image_path}")
    print(f"Image shape: {img.shape}")
    
    return img

def main():
    # Example usage - replace with your image path
    image_path = input("Enter the path to your image: ")
    loaded_image = load_image(image_path)
    
    if loaded_image is not None:
        print("Image loaded successfully!")

if __name__ == "__main__":
    main()