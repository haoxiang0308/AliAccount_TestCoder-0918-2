import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension for the script"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def process_image():
    # Load an image from file
    img = cv2.imread('test_image.jpg')
    
    if img is None:
        print("Error: Could not load image. Please make sure 'test_image.jpg' exists.")
        return
    
    print("Image loaded successfully!")
    print(f"Image shape: {img.shape}")
    
    # NOTE: We're skipping the display part since there's no GUI environment available
    # In a proper GUI environment, you would use:
    # cv2.imshow('Original Image', img)
    # cv2.waitKey(0)
    # cv2.destroyAllWindows()
    
    # Generate a random filename for a Python script
    random_script_filename = generate_random_filename()
    
    # Create the content for a Python script that would process images
    script_content = f'''import cv2
import numpy as np

# This is a randomly generated script
def main():
    # Load the image
    img = cv2.imread('test_image.jpg')
    
    if img is not None:
        print("Processing image of shape:", img.shape)
        # Save the image with a new name
        cv2.imwrite('{random_script_filename.replace(".py", "_output.jpg")}', img)
        print("Image processed and saved!")
    else:
        print("Could not load image")

if __name__ == "__main__":
    main()
'''
    
    # Save the Python script with the random filename
    with open(random_script_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved successfully as: {random_script_filename}")

if __name__ == "__main__":
    process_image()