import math
import random
import string

def factorial(n):
    """
    Calculate the factorial of a non-negative integer n.

    Args:
        n (int): The number to calculate the factorial for. Must be non-negative.

    Returns:
        int: The factorial of n.

    Raises:
        ValueError: If n is negative.
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers.")
    # Using the math library for efficiency
    return math.factorial(n)

# Generate a random filename
def generate_random_filename():
    """Generates a random string of 10 lowercase letters."""
    return ''.join(random.choices(string.ascii_lowercase, k=10))

# Save the function definition to a randomly named Python file
def save_function_to_random_file():
    """Saves the 'factorial' function code to a new file with a random name."""
    random_filename = generate_random_filename()
    full_path = f"/workspace/{random_filename}.py"
    
    # Get the source code of the 'factorial' function
    # For simplicity, we'll write the function definition directly
    function_code = '''import math

def factorial(n):
    """
    Calculate the factorial of a non-negative integer n.

    Args:
        n (int): The number to calculate the factorial for. Must be non-negative.

    Returns:
        int: The factorial of n.

    Raises:
        ValueError: If n is negative.
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers.")
    # Using the math library for efficiency
    return math.factorial(n)
'''
    
    with open(full_path, 'w') as f:
        f.write(function_code)
    
    print(f"Function saved to {full_path}")
    return full_path

if __name__ == "__main__":
    # Example usage
    try:
        num = 5
        result = factorial(num)
        print(f"The factorial of {num} is {result}")
    except ValueError as e:
        print(f"Error: {e}")
    
    # Save the function to a random file
    saved_file_path = save_function_to_random_file()
