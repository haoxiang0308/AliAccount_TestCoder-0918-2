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
    
    # Display the image in a window
    cv2.imshow('Original Image', img)
    
    # Wait for a key press (0 means wait indefinitely)
    print("Press any key to close the image window and continue...")
    cv2.waitKey(0)
    
    # Close all OpenCV windows
    cv2.destroyAllWindows()
    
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