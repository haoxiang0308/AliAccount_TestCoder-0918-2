import cv2
import numpy as np

# This is a randomly generated script
def main():
    # Load the image
    img = cv2.imread('test_image.jpg')
    
    if img is not None:
        print("Processing image of shape:", img.shape)
        # Save the image with a new name
        cv2.imwrite('b70eril3rs_output.jpg', img)
        print("Image processed and saved!")
    else:
        print("Could not load image")

if __name__ == "__main__":
    main()
