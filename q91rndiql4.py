import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension for the script"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image
    img = cv2.imread('test_image.png')
    
    if img is None:
        print("Error: Could not load image")
        return
    
    print(f"Image loaded successfully. Shape: {img.shape}")
    
    # Generate a random filename for the script
    random_filename = generate_random_filename()
    
    # Save this script to a randomly named .py file
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved successfully as {random_filename}")

if __name__ == "__main__":
    main()