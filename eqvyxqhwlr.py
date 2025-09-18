def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
        TypeError: If n is not an integer
    """
    # Check if n is an integer
    if not isinstance(n, int):
        raise TypeError("Input must be an integer")
    
    # Check if n is non-negative
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    # Base case
    if n == 0 or n == 1:
        return 1
    
    # Recursive case
    return n * factorial(n - 1)


# Example usage
if __name__ == "__main__":
    # Test the function
    test_values = [0, 1, 5, 10]
    for val in test_values:
        result = factorial(val)
        print(f"{val}! = {result}")