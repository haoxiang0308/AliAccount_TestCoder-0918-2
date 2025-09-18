import cv2
import sys
import os

def main():
    # Check if image path is provided as command line argument
    if len(sys.argv) != 2:
        print("Usage: python script.py <image_path>")
        sys.exit(1)
    
    image_path = sys.argv[1]
    
    # Check if the image file exists
    if not os.path.exists(image_path):
        print(f"Error: Image file '{image_path}' not found.")
        sys.exit(1)
    
    # Load the image
    image = cv2.imread(image_path)
    
    # Check if image was loaded successfully
    if image is None:
        print(f"Error: Could not load image from '{image_path}'.")
        sys.exit(1)
    
    print("Image loaded successfully.")
    
    # Save a copy of the image with a new name
    base_name = os.path.splitext(os.path.basename(image_path))[0]
    save_path = f"{base_name}_copy.jpg"
    success = cv2.imwrite(save_path, image)
    
    if success:
        print(f"Image saved as '{save_path}'")
    else:
        print(f"Error: Could not save image as '{save_path}'")

if __name__ == "__main__":
    main()