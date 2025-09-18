import cv2
import numpy as np

# Create a simple test image (black background with a white rectangle)
image = np.zeros((300, 300, 3), dtype=np.uint8)
cv2.rectangle(image, (50, 50), (250, 250), (255, 255, 255), -1)

# Save the test image
cv2.imwrite('test_image.jpg', image)
print("Test image 'test_image.jpg' created successfully.")