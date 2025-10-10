import cv2
import numpy as np
import os

# Load an image from the workspace directory
image_path = 'workspace/lena512color.tiff'  # Common test image
if os.path.exists(image_path):
    img = cv2.imread(image_path)
else:
    # Create a simple synthetic image if the file doesn't exist
    print(f"Image {image_path} not found. Creating a synthetic image.")
    img = np.random.randint(0, 255, (512, 512, 3), dtype=np.uint8)

# Display the image in a window
cv2.imshow('Loaded Image', img)
cv2.waitKey(0) # Wait for a key press
cv2.destroyAllWindows() # Close the window

# Save the script to a randomly named .py file
import random
import string

random_name = 'script_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
with open(random_name, 'w') as f:
    f.write('# OpenCV Image Load and Display Script\\n')
    f.write('# Saved to: ' + random_name + '\\n\\n')
    f.write('import cv2\\n')
    f.write('import numpy as np\\n')
    f.write('import os\\n\\n')
    f.write('# Load an image from the workspace directory\\n')
    f.write('image_path = "workspace/lena512color.tiff"  # Common test image\\n') # Fixed quote escaping
    f.write('if os.path.exists(image_path):\\n')
    f.write('    img = cv2.imread(image_path)\\n')
    f.write('else:\\n')
    f.write('    # Create a simple synthetic image if the file doesn\\'t exist\\n')
    f.write('    print(f\\"Image {image_path} not found. Creating a synthetic image.\\")\\n')
    f.write('    img = np.random.randint(0, 255, (512, 512, 3), dtype=np.uint8)\\n\\n')
    f.write('# Display the image in a window\\n')
    f.write('cv2.imshow(\\"Loaded Image\\", img)\\n')
    f.write('cv2.waitKey(0) # Wait for a key press\\n')
    f.write('cv2.destroyAllWindows() # Close the window\\n')

print(f'Script saved as {random_name}')