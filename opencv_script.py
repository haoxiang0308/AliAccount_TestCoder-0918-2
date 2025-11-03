import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext='.jpg'):
    """Generate a random filename with specified extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def load_display_save_image(image_path):
    """Load an image, display it if possible, and save it with a random name"""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Check if we're in a headless environment before trying to display
    import os
    if os.environ.get('DISPLAY') is None:
        # Running in headless environment, skip display
        print("Running in headless environment, skipping image display")
    else:
        # Try to display the image, but handle headless environments
        try:
            cv2.imshow('Loaded Image', img)
            # Wait for a key press
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error:
            print("Could not display image (likely running in headless environment)")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename('.jpg')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved as: {random_filename}")
    else:
        print("Error: Could not save image")

# Example usage with a placeholder image
# Note: You'll need to provide an actual image path
if __name__ == "__main__":
    # For demonstration purposes, let's create a sample image if no image exists
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 0]  # Blue background
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
    
    # Save the sample image temporarily
    temp_image_path = "temp_sample_image.jpg"
    cv2.imwrite(temp_image_path, sample_img)
    
    # Load, display, and save with random name
    load_display_save_image(temp_image_path)
    
    # Clean up the temporary image
    if os.path.exists(temp_image_path):
        os.remove(temp_image_path)