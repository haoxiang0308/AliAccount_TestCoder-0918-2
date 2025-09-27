import numpy as np

# Generate two random 3x3 matrices
matrix_a = np.random.rand(3, 3)
matrix_b = np.random.rand(3, 3)

print("Matrix A:")
print(matrix_a)
print("\nMatrix B:")
print(matrix_b)

# Perform matrix multiplication
result = np.dot(matrix_a, matrix_b)
# Alternatively, you can use the @ operator: result = matrix_a @ matrix_b

print("\nResult of A @ B:")
print(result)
