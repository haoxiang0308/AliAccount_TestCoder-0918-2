import random
import string


def factorial(n):
    """
    Calculate the factorial of a non-negative integer n.
    
    Args:
        n (int): A non-negative integer
        
    Returns:
        int: The factorial of n
        
    Raises:
        ValueError: If n is negative
        TypeError: If n is not an integer
    """
    if not isinstance(n, int):
        raise TypeError("Input must be an integer")
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    if n == 0 or n == 1:
        return 1
    else:
        result = 1
        for i in range(2, n + 1):
            result *= i
        return result


# Generate a random filename
def generate_random_filename():
    """Generate a random Python filename."""
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(8))
    return f"/workspace/factorial_{random_part}.py"


# Save the function to a randomly named Python file
def save_factorial_function():
    """Save the factorial function to a randomly named Python file."""
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as f:
        f.write('''def factorial(n):
    """
    Calculate the factorial of a non-negative integer n.
    
    Args:
        n (int): A non-negative integer
        
    Returns:
        int: The factorial of n
        
    Raises:
        ValueError: If n is negative
        TypeError: If n is not an integer
    """
    if not isinstance(n, int):
        raise TypeError("Input must be an integer")
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    if n == 0 or n == 1:
        return 1
    else:
        result = 1
        for i in range(2, n + 1):
            result *= i
        return result
''')
    
    print(f"Factorial function saved to {random_filename}")
    return random_filename


# Example usage
if __name__ == "__main__":
    # Calculate factorial of 5 as an example
    print(f"Factorial of 5 is: {factorial(5)}")
    
    # Save the function to a randomly named file
    save_factorial_function()