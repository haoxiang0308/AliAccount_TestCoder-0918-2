import random

def factorial(n):
    """Calculates the factorial of a non-negative integer n."""
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers.")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

# Generate a random filename
random_filename = f"factorial_func_{random.randint(1000, 9999)}.py"

# Save the function definition to the random file
with open(random_filename, 'w') as f:
    # Get the source code of the function
    func_source = '''def factorial(n):
    """Calculates the factorial of a non-negative integer n."""
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers.")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result'''
    f.write(func_source)

print(f"Factorial function saved to {random_filename}")
