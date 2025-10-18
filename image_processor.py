import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return random_name + extension

def load_and_display_image(image_path):
    """Load and display an image using OpenCV."""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    # Display the image
    cv2.imshow('Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    return img

def save_script_with_random_name():
    """Save this script with a randomly generated name."""
    # Get the content of the current script
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return random_name + extension

def load_and_display_image(image_path):
    """Load and display an image using OpenCV."""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return None
    
    # Display the image
    cv2.imshow('Image', img)
    
    # Wait for a key press and then close the window
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    return img

def main():
    # Example usage - replace with your image path
    image_path = input("Enter the path to your image: ")
    loaded_image = load_and_display_image(image_path)
    
    if loaded_image is not None:
        print("Image loaded and displayed successfully!")

if __name__ == "__main__":
    main()'''

    # Generate a random filename
    random_filename = generate_random_filename('.py')
    
    # Write the script content to the new file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")
    return random_filename

def main():
    # Example usage - replace with your image path
    image_path = input("Enter the path to your image: ")
    
    # Check if the image file exists
    if not os.path.exists(image_path):
        print(f"Error: Image file does not exist at {image_path}")
        return
    
    loaded_image = load_and_display_image(image_path)
    
    if loaded_image is not None:
        print("Image loaded and displayed successfully!")
        
        # Save the script with a random name
        save_script_with_random_name()

if __name__ == "__main__":
    main()