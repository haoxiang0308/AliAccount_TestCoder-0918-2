import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Load an image
    img = cv2.imread('sample_image.jpg')
    
    if img is None:
        print("Error: Could not load image 'sample_image.jpg'")
        return
    
    print("Image loaded successfully!")
    print(f"Image shape: {img.shape}")
    
    # Instead of displaying in a GUI (which doesn't work in headless environments),
    # we'll save a modified version of the image
    # Draw a diagonal line on the image to demonstrate processing
    height, width = img.shape[:2]
    cv2.line(img, (0, 0), (width, height), (0, 0, 255), 5)
    
    # Save the processed image
    processed_img_name = "processed_image.jpg"
    cv2.imwrite(processed_img_name, img)
    print(f"Processed image saved as: {processed_img_name}")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the Python script with OpenCV operations to the randomly named file
    script_content = f'''import cv2
import numpy as np

# Load an image
img = cv2.imread('sample_image.jpg')

if img is not None:
    print("Image loaded successfully!")
    print(f"Image shape {{img.shape}}")
    
    # Process the image (draw a diagonal line)
    height, width = img.shape[:2]
    cv2.line(img, (0, 0), (width, height), (0, 0, 255), 5)
    
    # Save the processed image
    cv2.imwrite("processed_output.jpg", img)
    print("Image processing completed and saved as processed_output.jpg")
else:
    print("Error: Could not load image")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved to: {random_filename}")

if __name__ == "__main__":
    main()