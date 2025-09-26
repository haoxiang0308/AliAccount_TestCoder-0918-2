import cv2
import numpy as np
import os

# Load an image from the workspace or use a placeholder if it doesn't exist
image_path = '/workspace/placeholder_image.jpg'  # This path might not exist initially
image = cv2.imread(image_path)

if image is None:
    # Create a simple placeholder image if the file is not found
    print(f"Image at {image_path} not found. Creating a placeholder image.")
    image = 255 * np.ones((300, 300, 3), dtype=np.uint8)  # Creates a white 300x300 image
    # Draw some text on the placeholder
    cv2.putText(image, 'Placeholder Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2, cv2.LINE_AA)

# Note: cv2.imshow is skipped due to lack of GUI support in the environment.

# Generate a random filename for the saved image
random_filename = f'/workspace/processed_image_{np.random.randint(10000, 99999)}.jpg'

# Save the image with the random filename
cv2.imwrite(random_filename, image)
print(f"Image saved as {random_filename}")

# As per the request, save this script file with a random name too.
# Generate a random filename for the script itself
script_random_filename = f'/workspace/random_script_{np.random.randint(10000, 99999)}.py'

# Write the content of this script to the new file
script_content = '''import cv2
import numpy as np
import os

# Load an image from the workspace or use a placeholder if it doesn't exist
image_path = '/workspace/placeholder_image.jpg'  # This path might not exist initially
image = cv2.imread(image_path)

if image is None:
    # Create a simple placeholder image if the file is not found
    print(f"Image at {image_path} not found. Creating a placeholder image.")
    image = 255 * np.ones((300, 300, 3), dtype=np.uint8)  # Creates a white 300x300 image
    # Draw some text on the placeholder
    cv2.putText(image, 'Placeholder Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2, cv2.LINE_AA)

# Note: cv2.imshow is skipped due to lack of GUI support in the environment.

# Generate a random filename for the saved image
random_filename = f'/workspace/processed_image_{np.random.randint(10000, 99999)}.jpg'

# Save the image with the random filename
cv2.imwrite(random_filename, image)
print(f"Image saved as {random_filename}")

# As per the request, save this script file with a random name too.
# Generate a random filename for the script itself
script_random_filename = f'/workspace/random_script_{np.random.randint(10000, 99999)}.py'

# Write the content of this script to the new file
script_content = "<original_script_content>"
with open(script_random_filename, 'w') as f:
    f.write(script_content)

print(f"Script saved as {script_random_filename}")
'''
with open(script_random_filename, 'w') as f:
    f.write(script_content)

print(f"Script saved as {script_random_filename}")
