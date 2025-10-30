from PIL import Image, ImageDraw
import random
import string
from datetime import datetime

def generate_random_filename(ext=".jpg"):
    """Generate a random filename with the given extension."""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"image_{timestamp}_{random_string}{ext}"

# Create a sample image
width, height = 300, 300
img = Image.new('RGB', (width, height), color=(70, 130, 180))  # Steel blue background
draw = ImageDraw.Draw(img)

# Draw some shapes
draw.rectangle([50, 50, 250, 250], fill=(220, 20, 60))  # Crimson square
draw.ellipse([100, 100, 200, 200], fill=(255, 215, 0))   # Gold circle

# Add some text (using a simple way)
for i in range(0, width, 20):
    for j in range(0, height, 20):
        if random.random() > 0.7:
            draw.point((i, j), fill=(255, 255, 255))

# Save the image
img.save('sample_test.jpg')
print("Sample image 'sample_test.jpg' created successfully!")

# Also create a random-named version as per the original request
random_name = generate_random_filename('.jpg')
img.save(random_name)
print(f"Randomly named image '{random_name}' created successfully!")