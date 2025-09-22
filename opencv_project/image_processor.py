import cv2
import numpy as np
import uuid
import os
import sys

# Create a simple image (black background with a colored rectangle)
def create_sample_image():
    # Create a black image
    img = np.zeros((400, 400, 3), dtype=np.uint8)
    
    # Draw a blue rectangle
    cv2.rectangle(img, (50, 50), (350, 350), (255, 0, 0), -1)
    
    # Draw a green circle
    cv2.circle(img, (200, 200), 100, (0, 255, 0), -1)
    
    # Draw a red line
    cv2.line(img, (0, 0), (400, 400), (0, 0, 255), 5)
    
    return img

# Generate a random filename
def generate_random_filename():
    return f"image_{uuid.uuid4().hex}.jpg"

# Check if we're in a headless environment
def is_headless():
    # Check if DISPLAY environment variable is set (Linux/Unix)
    if 'DISPLAY' in os.environ:
        return False
    # For Windows, we could check for other conditions
    # For now, we'll assume headless if no DISPLAY
    return True

# Display image if possible
def try_display_image(image):
    if is_headless():
        print("Headless environment detected. Skipping image display.")
        print("Image processing completed successfully.")
        return False
    
    try:
        # Only attempt to display if not in headless mode
        cv2.imshow('Sample Image', image)
        print("Displaying image. Press any key in the image window to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        return True
    except cv2.error as e:
        print("Warning: Could not display image")
        print("Image processing completed successfully, but display is not available.")
        return False

# Main function
def main():
    # Create a sample image
    image = create_sample_image()
    
    # Generate a random filename
    filename = generate_random_filename()
    
    # Save the image
    cv2.imwrite(filename, image)
    print(f"Image saved as {filename}")
    
    # Try to display the image
    try_display_image(image)
    
    # Verify the file was saved
    if os.path.exists(filename):
        print(f"Verified: {filename} exists")
        # Show image information
        img_info = cv2.imread(filename)
        if img_info is not None:
            h, w, c = img_info.shape
            print(f"Image dimensions: {w}x{h} pixels, {c} channels")
        else:
            print("Warning: Could not read the saved image")
    else:
        print(f"Error: {filename} was not saved properly")

if __name__ == "__main__":
    main()