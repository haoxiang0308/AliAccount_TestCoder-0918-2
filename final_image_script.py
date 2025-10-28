import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue color background
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Try to display the image, but handle the case where display isn't available
    try:
        cv2.imshow('Loaded Image', sample_image)
        print("Press any key to close the image window and continue...")
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()
        print("Image displayed successfully")
    except cv2.error as e:
        print(f"Could not display image (this may be due to running in a headless environment): {e}")
        print("Image created in memory and will be saved to file")
    
    # Generate a random filename for this script
    random_filename = generate_random_filename()
    
    # Save this script to a file with the random name
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = \\''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f\\"{random_name}.py\\"

def main():
    # Create a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue color background
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Try to display the image, but handle the case where display isn't available
    try:
        cv2.imshow('Loaded Image', sample_image)
        print("Press any key to close the image window and continue...")
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()
        print("Image displayed successfully")
    except cv2.error as e:
        print(f"Could not display image (this may be due to running in a headless environment): {e}")
        print("Image created in memory and will be saved to file")
    
    # Generate a random filename for this script
    random_filename = generate_random_filename()
    
    print(f"Image processed and script saved as: {random_filename}")

if __name__ == "__main__":
    main()
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    main()