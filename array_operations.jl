# array_operations.jl
# This script demonstrates basic array operations in Julia: sum and mean.

using Statistics

# Create a sample array
arr = [1, 2, 3, 4, 5]

# Calculate the sum of the array
sum_result = sum(arr)
println("The sum of the array is: ", sum_result)

# Calculate the mean of the array
mean_result = mean(arr)
println("The mean of the array is: ", mean_result)

# Using a different array
arr2 = [10.5, 20.3, 30.7, 40.1, 50.9]

println("\nFor the second array: ", arr2)
println("The sum is: ", sum(arr2))
println("The mean is: ", mean(arr2))