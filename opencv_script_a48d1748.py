#!/usr/bin/env python3
"""
OpenCV Image Loader and Display Script
This script creates a sample image, displays it, and saves it with a random name.
"""

import cv2
import numpy as np
import uuid
import os

def create_sample_image():
    """Create a sample image with shapes and text."""
    # Create a black image
    img = np.zeros((400, 600, 3), dtype=np.uint8)
    
    # Draw a blue rectangle
    cv2.rectangle(img, (50, 50), (250, 200), (255, 0, 0), -1)
    
    # Draw a green circle
    cv2.circle(img, (400, 150), 75, (0, 255, 0), -1)
    
    # Draw red lines
    cv2.line(img, (0, 0), (600, 400), (0, 0, 255), 5)
    cv2.line(img, (600, 0), (0, 400), (0, 0, 255), 5)
    
    # Add text
    cv2.putText(img, 'OpenCV Demo', (150, 300), cv2.FONT_HERSHEY_SIMPLEX, 2, (255, 255, 255), 3)
    
    return img

def main():
    # Create a sample image
    image = create_sample_image()
    
    # Generate a random filename
    random_filename = f"image_{uuid.uuid4().hex}.jpg"
    
    # Save the image
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved as {random_filename}")
        # Verify the file was created
        if os.path.exists(random_filename):
            print(f"File {random_filename} exists in the current directory.")
        else:
            print(f"Warning: File {random_filename} was not found after saving.")
    else:
        print("Failed to save the image.")
    
    return random_filename

if __name__ == "__main__":
    filename = main()
    print(f"Process completed. Image saved as: {filename}")