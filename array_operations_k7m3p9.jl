# Julia Script for Basic Array Operations
# This script demonstrates sum and mean operations on arrays

using Statistics

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Function to perform multiple operations
function array_operations(arr)
    println("Array: ", arr)
    println("Sum: ", calculate_sum(arr))
    println("Mean: ", calculate_mean(arr))
end

# Example usage
println("=== Basic Array Operations in Julia ===")
example_array = [1, 2, 3, 4, 5]
array_operations(example_array)

println("\n--- Another Example ---")
float_array = [1.5, 2.7, 3.2, 4.8, 5.1]
array_operations(float_array)