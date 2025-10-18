import cv2
import numpy as np

# Create a simple test image (a colored rectangle with some text)
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 100, 50]  # Blue, Green, Red

# Draw a rectangle
cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)

# Add some text
cv2.putText(img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)

# Save the image
cv2.imwrite('test_image.jpg', img)
print("Test image created: test_image.jpg")