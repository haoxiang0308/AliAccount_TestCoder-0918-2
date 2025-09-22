import numpy as np

def matrix_multiply_demo():
    # Create two random matrices
    matrix_a = np.random.rand(3, 3)
    matrix_b = np.random.rand(3, 3)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    # Display the results
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    print("\nResult of A × B:")
    print(result)
    
    # Additional example with specific matrices
    print("\n" + "="*40)
    print("Additional Example:")
    # Define specific matrices
    mat1 = np.array([[1, 2, 3],
                     [4, 5, 6]])
    
    mat2 = np.array([[7, 8],
                     [9, 10],
                     [11, 12]])
    
    # Multiply them
    result2 = np.dot(mat1, mat2)
    
    print("Matrix 1 (2×3):")
    print(mat1)
    print("\nMatrix 2 (3×2):")
    print(mat2)
    print("\nResult (2×2):")
    print(result2)

if __name__ == "__main__":
    matrix_multiply_demo()