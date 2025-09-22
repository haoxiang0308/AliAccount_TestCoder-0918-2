import numpy as np
import random
import string

def calculate_average(input_array):
    """
    Calculate the average value of an input array
    """
    if len(input_array) == 0:
        raise ValueError("Input array is empty")
    
    return np.mean(input_array)

def generate_random_filename(extension=".txt"):
    """
    Generate a random filename with the specified extension
    """
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return random_name + extension

def main():
    # Example input array
    data = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    
    # Calculate average
    avg = calculate_average(data)
    
    # Generate random filename
    filename = generate_random_filename(".txt")
    
    # Save result to file
    with open(filename, 'w') as f:
        f.write(f"Input array: {data}\n")
        f.write(f"Average value: {avg}\n")
    
    print(f"Result saved to {filename}")

if __name__ == "__main__":
    main()