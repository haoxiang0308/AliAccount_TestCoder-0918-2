import cv2
import numpy as np

# Create a sample image (black background with a white rectangle)
image = np.zeros((400, 400, 3), dtype=np.uint8)
cv2.rectangle(image, (100, 100), (300, 300), (255, 255, 255), -1)

# Save the sample image
cv2.imwrite('sample_image.jpg', image)
print("Sample image 'sample_image.jpg' created.")