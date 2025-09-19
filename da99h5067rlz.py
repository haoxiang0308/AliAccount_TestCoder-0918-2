import cv2
import numpy as np
import random
import string

def generate_random_image_name():
    """Generate a random name for saving the image"""
    return ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'

def main():
    # Create a sample image (black image with a white rectangle)
    img = np.zeros((400, 400, 3), dtype=np.uint8)
    cv2.rectangle(img, (100, 100), (300, 300), (255, 255, 255), -1)
    
    # Add some text to the image
    cv2.putText(img, 'OpenCV Demo', (80, 200), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 255), 2)
    
    # Generate a random filename and save the image
    save_name = generate_random_image_name()
    cv2.imwrite(save_name, img)
    print(f"Image saved as {save_name}")
    print("Display functionality skipped in headless environment")

if __name__ == "__main__":
    main()