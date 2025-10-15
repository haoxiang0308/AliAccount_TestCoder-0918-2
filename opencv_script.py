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
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press and close the window
    print("Press any key on the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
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