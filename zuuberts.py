import numpy as np

def matrix_multiply_demo():
    """
    Demonstrates matrix multiplication using NumPy.
    Creates two random matrices and multiplies them.
    """
    # Create two random matrices
    # Matrix A: 3x4
    matrix_a = np.random.rand(3, 4)
    
    # Matrix B: 4x2
    matrix_b = np.random.rand(4, 2)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    # Display the results
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    print("\nResult of A × B (3x2):")
    print(result)
    
    # Demonstrate element-wise multiplication for comparison
    print("\nElement-wise multiplication of two 3x3 matrices:")
    matrix_c = np.random.rand(3, 3)
    matrix_d = np.random.rand(3, 3)
    
    element_wise_result = matrix_c * matrix_d
    dot_product_result = np.dot(matrix_c, matrix_d)
    
    print("Matrix C:")
    print(matrix_c)
    print("\nMatrix D:")
    print(matrix_d)
    print("\nElement-wise multiplication (C * D):")
    print(element_wise_result)
    print("\nMatrix multiplication (C × D):")
    print(dot_product_result)

# Execute the function when the script is run
if __name__ == "__main__":
    matrix_multiply_demo()