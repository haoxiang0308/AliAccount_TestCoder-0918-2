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
    # Load an image in memory (creating a sample image since no file is provided)
    # This simulates loading an actual image file
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue color background
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    print("Image loaded and processed in memory")
    
    # Generate a random filename for this script
    random_filename = generate_random_filename()
    
    # Save this script to a file with the random name
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    \"\"\"Generate a random filename with .py extension\"\"\"
    random_name = \\''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f\\"{random_name}.py\\"

def main():
    # Load an image in memory (creating a sample image since no file is provided)
    # This simulates loading an actual image file
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue color background
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    print("Image loaded and processed in memory")
    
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