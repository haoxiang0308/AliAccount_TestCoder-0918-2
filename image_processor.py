import cv2
import numpy as np
import os

def load_and_display_image(image_path):
    """
    Loads an image from the specified path, displays it, and saves it back with a random name.
    """
    # Load the image
    img = cv2.imread(image_path)

    # Check if image is loaded successfully
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return

    # (Display functionality removed for non-GUI environment)
    print("Image loaded successfully.")

    # Generate a random filename
    random_filename = f"processed_image_{np.random.randint(10000, 99999)}.png"

    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save the image.")

if __name__ == "__main__":
    # Example usage: load an image from the current directory named 'input_image.jpg'
    # For the purpose of this example, we'll create a simple synthetic image first.
    synthetic_img = np.random.randint(0, 255, (300, 300, 3), dtype=np.uint8)
    cv2.imwrite("input_image.jpg", synthetic_img)
    print("Created a synthetic input image: input_image.jpg")

    # Now run the main function
    load_and_display_image("input_image.jpg")