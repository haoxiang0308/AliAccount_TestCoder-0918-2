import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext='.py'):
    """Generate a random filename with specified extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def process_image(image_path):
    """Load an image, display it if possible, and demonstrate OpenCV functionality"""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Check if we're in a headless environment before trying to display
    if os.environ.get('DISPLAY') is None:
        # Running in headless environment, skip display
        print("Running in headless environment, skipping image display")
    else:
        # Try to display the image
        try:
            cv2.imshow('Loaded Image', img)
            # Wait for a key press
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error:
            print("Could not display image (likely running in headless environment)")
    
    print(f"Image processed successfully: {image_path}")
    return img

# Example usage
if __name__ == "__main__":
    # For demonstration, create a sample image
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 0]  # Blue background
    
    # Draw some shapes
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
    
    # Save the sample image temporarily
    temp_image_path = "temp_sample_image.jpg"
    cv2.imwrite(temp_image_path, sample_img)
    
    # Process the image
    process_image(temp_image_path)
    
    # Clean up the temporary image
    if os.path.exists(temp_image_path):
        os.remove(temp_image_path)
    
    # Now, save this script to a randomly named .py file
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext='\\.py'):
    """Generate a random filename with specified extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def process_image(image_path):
    """Load an image, display it if possible, and demonstrate OpenCV functionality"""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Check if we\\'re in a headless environment before trying to display
    if os.environ.get('DISPLAY') is None:
        # Running in headless environment, skip display
        print("Running in headless environment, skipping image display")
    else:
        # Try to display the image
        try:
            cv2.imshow('Loaded Image', img)
            # Wait for a key press
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error:
            print("Could not display image (likely running in headless environment)")
    
    print(f"Image processed successfully: {image_path}")
    return img

# Example usage
if __name__ == "__main__":
    # For demonstration, create a sample image
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 0]  # Blue background
    
    # Draw some shapes
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
    
    # Save the sample image temporarily
    temp_image_path = "temp_sample_image.jpg"
    cv2.imwrite(temp_image_path, sample_img)
    
    # Process the image
    process_image(temp_image_path)
    
    # Clean up the temporary image
    if os.path.exists(temp_image_path):
        os.remove(temp_image_path)
'''
    
    # Generate random filename and save the script
    random_script_name = generate_random_filename('.py')
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved as: {random_script_name}")