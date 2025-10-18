import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def create_opencv_script():
    # The OpenCV script content
    opencv_script = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.jpg"

def main():
    # Create a sample image (since we don't know if a specific image exists)
    # This creates a colorful test image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:, :] = [255, 100, 50]  # Blue channel, green, red
    
    # Add some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'OpenCV Test', (70, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    print("Created a sample image...")
    
    # Try to display the image, but handle the case where display is not available
    try:
        cv2.imshow('Sample Image', sample_image)
        print("Displaying the generated sample image...")
        print("Press any key on the image window to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error as e:
        print(f"Could not display image (likely running in headless environment): {{e}}")
        print("Continuing to save the image...")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename()
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, sample_image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Failed to save the image")

if __name__ == "__main__":
    main()
'''
    
    # Generate a random filename for the Python script
    random_script_name = generate_random_filename()
    
    # Write the OpenCV script to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(opencv_script)
    
    print(f"OpenCV script saved to randomly named file: {random_script_name}")
    return random_script_name

if __name__ == "__main__":
    create_opencv_script()