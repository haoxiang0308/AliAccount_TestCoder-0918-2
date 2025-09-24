import cv2
import numpy as np
import os

def main():
    # Load an image from the current directory. You can change the filename as needed.
    # For this example, let's assume an image named 'input.jpg' exists.
    # If it doesn't, we'll create a simple synthetic image.
    image_path = 'input.jpg'
    if os.path.exists(image_path):
        image = cv2.imread(image_path)
        print(f"Loaded image from {image_path}")
    else:
        print(f"Image {image_path} not found. Creating a sample image.")
        # Create a sample image: a 300x300 blue background with a red rectangle
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 0, 0]  # Blue background
        cv2.rectangle(image, (100, 100), (200, 200), (0, 0, 255), -1)  # Red rectangle

    # Skipping image display as no GUI is available.
    print("Skipping image display (no GUI available).")

    # Save the image (original or synthetic) with a random filename
    import random
    import string
    random_filename = 'processed_image_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.png'
    cv2.imwrite(random_filename, image)
    print(f"Saved processed image as {random_filename}")

if __name__ == "__main__":
    main()
