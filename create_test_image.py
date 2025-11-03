import cv2
import numpy as np

# Create a simple test image with different colors and shapes
img = np.zeros((300, 300, 3), dtype=np.uint8)

# Add some shapes to make the image more interesting
cv2.rectangle(img, (50, 50), (250, 100), (255, 0, 0), -1)  # Blue rectangle
cv2.circle(img, (150, 200), 50, (0, 255, 0), -1)  # Green circle
cv2.putText(img, 'TEST', (100, 180), cv2.FONT_HERSHEY_SIMPLEX, 2, (0, 0, 255), 3)  # Red text

# Save the image
cv2.imwrite('test_image.jpg', img)
print("Test image created successfully!")