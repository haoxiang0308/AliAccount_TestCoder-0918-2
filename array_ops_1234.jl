# array_ops_1234.jl
# This script performs basic array operations.

# Create a sample array
arr = [1, 2, 3, 4, 5]

# Calculate the sum
sum_result = sum(arr)
println("Sum of the array: ", sum_result)

# Calculate the mean
mean_result = sum(arr) / length(arr)
println("Mean of the array: ", mean_result)