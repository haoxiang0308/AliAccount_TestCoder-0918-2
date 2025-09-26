import math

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
