# array_ops_8a3b1e.jl
# This script performs basic array operations like sum and mean.

# Define an example array
arr = [1, 2, 3, 4, 5]

# Calculate the sum of the array elements
sum_result = sum(arr)
println("Sum of the array: ", sum_result)

# Calculate the mean of the array elements
mean_result = mean(arr)
println("Mean of the array: ", mean_result)

# Define another array with floating point numbers
float_arr = [1.5, 2.5, 3.0, 4.5, 5.5]

# Calculate the sum and mean for the floating point array
sum_float = sum(float_arr)
mean_float = mean(float_arr)
println("Sum of the float array: ", sum_float)
println("Mean of the float array: ", mean_float)