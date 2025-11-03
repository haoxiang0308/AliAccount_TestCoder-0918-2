import cv2
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Load an image from file
img = cv2.imread('test_image.jpg')

if img is None:
    print("Error: Could not load image. Please make sure 'test_image.jpg' exists.")
else:
    print("Image loaded successfully!")
    
    # Check if we're in a GUI environment before trying to display
    display_available = os.getenv('DISPLAY') is not None
    
    if display_available:
        # Display the image in a window (only in GUI environment)
        cv2.imshow('Loaded Image', img)
        print("Displaying image. Press any key in the image window to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    else:
        print("Running in headless environment - image loaded but not displayed")
        print("In a GUI environment, the image would be displayed using cv2.imshow()")
    
    # Generate a random filename for this script
    random_filename = generate_random_filename()
    
    # Get the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Save this script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")