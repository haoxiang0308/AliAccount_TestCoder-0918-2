import numpy as np

def matrix_multiplication_demo():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("Matrix Multiplication using NumPy")
    print("="*35)
    
    # Create two random matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_b = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A × B:")
    print(result)
    
    # Verify dimensions
    print(f"\nDimensions: A{matrix_a.shape} × B{matrix_b.shape} = Result{result.shape}")
    
    # Additional example with random matrices
    print("\n" + "="*35)
    print("Random Matrix Multiplication Example:")
    
    # Create random matrices of compatible sizes
    rand_matrix_1 = np.random.rand(3, 4)
    rand_matrix_2 = np.random.rand(4, 2)
    
    rand_result = np.dot(rand_matrix_1, rand_matrix_2)
    
    print(f"Random Matrix 1 shape: {rand_matrix_1.shape}")
    print(f"Random Matrix 2 shape: {rand_matrix_2.shape}")
    print(f"Result shape: {rand_result.shape}")

if __name__ == "__main__":
    matrix_multiplication_demo()