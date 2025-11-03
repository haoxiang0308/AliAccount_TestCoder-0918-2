import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.jpg"

def process_image():
    # Load an image from file
    img = cv2.imread('test_image.jpg')
    
    if img is None:
        print("Error: Could not load image. Please make sure 'test_image.jpg' exists.")
        return
    
    print("Image loaded successfully!")
    print(f"Image shape: {img.shape}")
    
    # NOTE: We're skipping the display part since there's no GUI environment available
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save image.")

if __name__ == "__main__":
    process_image()