import numpy as np

def matrix_multiplication_demo():
    """
    Demonstrates matrix multiplication using NumPy
    """
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)
    matrix_b = np.random.rand(4, 2)
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A * B (3x2):")
    print(result)
    
    # Verify dimensions
    print(f"\nDimensions: A{matrix_a.shape} * B{matrix_b.shape} = Result{result.shape}")
    
    return result

if __name__ == "__main__":
    result = matrix_multiplication_demo()