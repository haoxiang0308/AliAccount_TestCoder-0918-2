import cv2
import numpy as np
import os
import random
import string

def main():
    # Load an image (using a placeholder; in a real scenario, you'd specify an actual image path)
    # For demonstration purposes, we'll create a simple synthetic image if no image exists
    img_path = "sample_image.jpg"
    
    # Check if the image file exists, if not create a synthetic one
    if os.path.exists(img_path):
        image = cv2.imread(img_path)
        print(f"Loaded image from {img_path}")
    else:
        # Create a sample image (a simple gradient)
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        for i in range(300):
            for j in range(300):
                image[i, j] = [i % 256, j % 256, (i+j) % 256]
        print("Created a synthetic sample image")
    
    if image is None:
        print("Could not load image.")
        return

    # Skip displaying the image since we're in a headless environment
    print("Image loaded successfully (skipping display in headless environment)")

    # Generate a random filename for the saved image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_path = f"output_{random_name}.jpg"
    
    # Save the image with the random name
    success = cv2.imwrite(output_path, image)
    
    if success:
        print(f"Image saved as {output_path}")
    else:
        print("Failed to save image")

if __name__ == "__main__":
    main()