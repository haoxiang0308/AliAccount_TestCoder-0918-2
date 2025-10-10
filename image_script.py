import cv2
import numpy as np
import os

# Load an image from the workspace directory or use a placeholder
image_path = '/workspace/placeholder_image.jpg'  # This path might not exist, so we'll create a blank image instead
image = np.zeros((300, 300, 3), dtype=np.uint8)  # Create a black image
image[:] = [255, 0, 0]  # Fill with blue color for visibility

# Display the image
cv2.imshow('Loaded Image', image)
cv2.waitKey(0)  # Wait for a key press
cv2.destroyAllWindows()  # Close the display window

# Save the script itself to a randomly named .py file
import random
import string

random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
script_content = '''import cv2
import numpy as np
import os

# Load an image from the workspace directory or use a placeholder
image_path = '/workspace/placeholder_image.jpg'  # This path might not exist, so we'll create a blank image instead
image = np.zeros((300, 300, 3), dtype=np.uint8)  # Create a black image
image[:] = [255, 0, 0]  # Fill with blue color for visibility

# Display the image
cv2.imshow('Loaded Image', image)
cv2.waitKey(0)  # Wait for a key press
cv2.destroyAllWindows()  # Close the display window

# Save the script itself to a randomly named .py file
import random
import string

random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
script_content = \"\"\"<original_script_content_here>\"\"\"

with open(random_name, 'w') as f:
    f.write(script_content)

print(f"Script saved as {random_name}")
'''
# The script content contains a placeholder for its own content to avoid infinite recursion during replacement.
# The actual content will be the text of this whole script.
original_script_content = '''import cv2
import numpy as np
import os

# Load an image from the workspace directory or use a placeholder
image_path = '/workspace/placeholder_image.jpg'  # This path might not exist, so we'll create a blank image instead
image = np.zeros((300, 300, 3), dtype=np.uint8)  # Create a black image
image[:] = [255, 0, 0]  # Fill with blue color for visibility

# Display the image
cv2.imshow('Loaded Image', image)
cv2.waitKey(0)  # Wait for a key press
cv2.destroyAllWindows()  # Close the display window

# Save the script itself to a randomly named .py file
import random
import string

random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
script_content = \"\"\"<original_script_content_here>\"\"\"

with open(random_name, 'w') as f:
    f.write(script_content)

print(f"Script saved as {random_name}")
'''

# Replace the placeholder in the script content string
script_content = script_content.replace('<original_script_content_here>', original_script_content)

with open(random_name, 'w') as f:
    f.write(script_content)

print(f"Script saved as {random_name}")
