# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return mean(arr)
end

# Function to demonstrate various array operations
function array_operations_demo()
    # Create a sample array
    sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    
    println("Sample array: ", sample_array)
    
    # Calculate sum
    arr_sum = calculate_sum(sample_array)
    println("Sum of array elements: ", arr_sum)
    
    # Calculate mean
    arr_mean = calculate_mean(sample_array)
    println("Mean of array elements: ", arr_mean)
    
    # Additional operations
    println("Maximum value: ", maximum(sample_array))
    println("Minimum value: ", minimum(sample_array))
    println("Length of array: ", length(sample_array))
    
    # Create another array with random values
    random_array = rand(1:100, 10)  # 10 random integers between 1 and 100
    println("\nRandom array: ", random_array)
    println("Sum of random array: ", calculate_sum(random_array))
    println("Mean of random array: ", calculate_mean(random_array))
end

# Using the Statistics module for mean function
using Statistics

# Run the demo
array_operations_demo()