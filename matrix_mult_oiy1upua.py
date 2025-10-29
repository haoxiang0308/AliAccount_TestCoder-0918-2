import numpy as np

def matrix_multiplication_demo():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("NumPy Matrix Multiplication Demo")
    print("=" * 35)
    
    # Create two random matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_b = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix A (2x3):")
    print(matrix_a)
    print("\nMatrix B (3x2):")
    print(matrix_b)
    
    # Perform matrix multiplication using @ operator (Python 3.5+)
    result1 = matrix_a @ matrix_b
    print("\nResult of A @ B (using @ operator):")
    print(result1)
    
    # Perform matrix multiplication using np.dot()
    result2 = np.dot(matrix_a, matrix_b)
    print("\nResult of np.dot(A, B):")
    print(result2)
    
    # Perform matrix multiplication using np.matmul()
    result3 = np.matmul(matrix_a, matrix_b)
    print("\nResult of np.matmul(A, B):")
    print(result3)
    
    # Verify all methods produce the same result
    print(f"\nAll methods produce same result: {np.array_equal(result1, result2) and np.array_equal(result2, result3)}")
    
    # Example with random matrices of different sizes
    print("\n" + "=" * 35)
    print("Random matrices example:")
    
    # Create random matrices
    random_a = np.random.rand(3, 4)
    random_b = np.random.rand(4, 2)
    
    print(f"Random matrix A shape: {random_a.shape}")
    print(f"Random matrix B shape: {random_b.shape}")
    
    random_result = np.matmul(random_a, random_b)
    print(f"Result matrix shape: {random_result.shape}")
    print("Result matrix:")
    print(random_result)

if __name__ == "__main__":
    matrix_multiplication_demo()