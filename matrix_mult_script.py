import numpy as np

def multiply_matrices():
    # Define two 3x3 matrices
    A = np.array([[1, 2, 3],
                  [4, 5, 6],
                  [7, 8, 9]])

    B = np.array([[9, 8, 7],
                  [6, 5, 4],
                  [3, 2, 1]])

    # Perform matrix multiplication
    C = np.dot(A, B)
    # Alternatively, you can use the @ operator: C = A @ B

    print("Matrix A:")
    print(A)
    print("\nMatrix B:")
    print(B)
    print("\nResult of A * B:")
    print(C)

if __name__ == "__main__":
    multiply_matrices()
