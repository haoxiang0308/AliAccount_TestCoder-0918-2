import numpy as np

def main():
    # Define two 2x2 matrices
    A = np.array([[1, 2], [3, 4]])
    B = np.array([[5, 6], [7, 8]])

    # Perform matrix multiplication using np.dot or the @ operator
    C = np.dot(A, B)
    # Alternatively: C = A @ B

    print("Matrix A:")
    print(A)
    print("\nMatrix B:")
    print(B)
    print("\nResult of A @ B:")
    print(C)

if __name__ == "__main__":
    main()