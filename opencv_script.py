import cv2
import numpy as np
import os
import random
import string

def main():
    # Create a sample image (since we don't have a specific image to load)
    # In a real scenario, you would load an actual image file
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue color in BGR format
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)  # Red circle
    
    # Since we're in a headless environment, skip displaying and just save
    print("Created sample image with shapes")
    
    # Generate a random filename for saving
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.png'
    
    # Save the image with the random filename
    cv2.imwrite(random_filename, sample_image)
    print(f"Image saved as: {random_filename}")
    
    # Also save the script itself with a random name
    script_random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + '.py'
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(script_random_name, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved with random name: {script_random_name}")

if __name__ == "__main__":
    main()