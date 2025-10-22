# Julia script for basic array operations
# This script demonstrates sum and mean calculations on arrays

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array: ", sum_result)

# Calculate the mean of the array
mean_result = mean(arr)
println("Mean of array: ", mean_result)

# Additional examples with different arrays
println("\n--- Additional Examples ---")

# Array with floating point numbers
float_arr = [1.5, 2.7, 3.2, 4.8, 5.1]
println("Float array: ", float_arr)
println("Sum of float array: ", sum(float_arr))
println("Mean of float array: ", mean(float_arr))

# Random array generation example
random_arr = rand(1:100, 10)  # Generate 10 random integers between 1 and 100
println("Random array: ", random_arr)
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))

# Using functions for reusability
function calculate_sum_and_mean(input_array)
    s = sum(input_array)
    m = mean(input_array)
    return s, m
end

# Test the function
test_array = [10, 20, 30, 40, 50]
sum_val, mean_val = calculate_sum_and_mean(test_array)
println("\n--- Function Test ---")
println("Test array: ", test_array)
println("Sum: ", sum_val)
println("Mean: ", mean_val)