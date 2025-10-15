import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .png extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.png"

def main():
    # Load an image
    img = cv2.imread('test_image.png')
    
    if img is None:
        print("Error: Could not load image")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press and close the window
    print("Press any key on the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save image")

if __name__ == "__main__":
    main()