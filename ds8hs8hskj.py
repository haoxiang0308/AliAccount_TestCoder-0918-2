import cv2
import numpy as np

# Load an image
img = cv2.imread('sample_image.jpg')

if img is not None:
    print("Image loaded successfully!")
    print(f"Image shape {img.shape}")
    
    # Process the image (draw a diagonal line)
    height, width = img.shape[:2]
    cv2.line(img, (0, 0), (width, height), (0, 0, 255), 5)
    
    # Save the processed image
    cv2.imwrite("processed_output.jpg", img)
    print("Image processing completed and saved as processed_output.jpg")
else:
    print("Error: Could not load image")
