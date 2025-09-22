# Basic Array Operations in Python

# Import necessary libraries
import numpy as np
import random

# Create a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Calculate sum of array elements
arr_sum = sum(arr)

# Calculate mean of array elements
arr_mean = np.mean(arr)

# Display results
print("Array:", arr)
print("Sum:", arr_sum)
print("Mean:", arr_mean)

# Let's also try with a random array
random_arr = [random.randint(1, 100) for _ in range(5)]
print("\nRandom Array:", random_arr)
print("Sum of random array:", sum(random_arr))
print("Mean of random array:", np.mean(random_arr))