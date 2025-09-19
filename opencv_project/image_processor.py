import cv2
import numpy as np
import random
import string
import os

def generate_random_string(length=10):
    """Generate a random string of fixed length."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def create_sample_image():
    """Create a sample image with OpenCV"""
    # Create a black image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    
    # Draw a blue rectangle
    cv2.rectangle(img, (50, 50), (250, 150), (255, 0, 0), -1)
    
    # Draw a green circle
    cv2.circle(img, (150, 200), 50, (0, 255, 0), -1)
    
    # Draw a red line
    cv2.line(img, (0, 0), (300, 300), (0, 0, 255), 5)
    
    return img

def main():
    # Create a sample image
    print("Creating a sample image...")
    img = create_sample_image()
    
    # Generate a random filename
    random_filename = generate_random_string() + ".jpg"
    
    # Save the image
    cv2.imwrite(random_filename, img)
    print(f"Image saved as {random_filename}")
    
    # Verify the file was saved
    if os.path.exists(random_filename):
        print("File saved successfully!")
    else:
        print("Error saving file.")

if __name__ == "__main__":
    main()