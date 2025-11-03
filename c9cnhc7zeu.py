import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_display_save_image(image_path="sample_image.jpg"):
    """
    Load an image, display information about it, and save this script with a random name.
    """
    # Try to load an image (using a sample image path)
    # If no image exists at the path, we'll create a simple colored image instead
    if os.path.exists(image_path):
        image = cv2.imread(image_path)
        if image is None:
            print(f"Could not load image from {image_path}")
            # Create a sample image instead
            image = np.zeros((300, 300, 3), dtype=np.uint8)
            image[:] = [255, 100, 0]  # Blue background
        else:
            print(f"Loaded image from {image_path} with shape {image.shape}")
    else:
        print(f"Image file {image_path} not found, creating a sample image...")
        # Create a sample image
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 100, 0]  # Blue background
        # Draw some shapes to make it more interesting
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.circle(image, (150, 150), 50, (0, 0, 255), -1)
    
    # Print image information instead of displaying it (since we're in a headless environment)
    print(f"Image shape: {image.shape}")
    print(f"Image data type: {image.dtype}")
    print("Image loaded successfully (display skipped in headless environment)")
    
    # Generate a random filename for this script
    random_filename = generate_random_filename(".py")
    
    # Read the current script content
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    # Write the script content to the new file with random name
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"This script has been saved with a random name: {random_filename}")
    
    return random_filename

if __name__ == "__main__":
    # Try to load an image (you can change the path as needed)
    # If no specific image exists, it will create a sample image
    random_file = load_display_save_image()