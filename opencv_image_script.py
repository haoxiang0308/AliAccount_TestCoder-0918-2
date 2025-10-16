import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def main():
    # Create a sample image with OpenCV
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'Sample Image', (60, 100), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Check for display availability before trying to display
    import os
    display_available = os.environ.get('DISPLAY') is not None
    
    if display_available:
        try:
            # Display the image
            cv2.imshow('Sample Image', sample_image)
            print("Displaying image. Press any key in the image window to continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error as e:
            print(f"Could not display image: {e}")
    else:
        print("Running in headless environment, skipping image display")
    
    # Save the script itself with a random name
    random_script_name = generate_random_filename('.py')
    
    # Read the current script
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script to a new file with random name
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_script_name}")

if __name__ == "__main__":
    main()