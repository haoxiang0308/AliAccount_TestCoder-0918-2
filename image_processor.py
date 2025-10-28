import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def process_image():
    # Create a sample image (since we don't have a specific image to load)
    # In a real scenario, you would load an actual image file
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue color background
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Display the image
    cv2.imshow('Sample Image', sample_image)
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Save the image to the randomly named .py file as requested
    # Note: This will create a .py file but it will contain image data, not Python code
    with open(random_filename, 'wb') as f:
        success, encoded_image = cv2.imencode('.png', sample_image)
        if success:
            f.write(encoded_image.tobytes())
    
    print(f"Image saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    process_image()