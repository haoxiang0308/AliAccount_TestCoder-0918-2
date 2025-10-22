# Basic Array Operations in Julia

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate maximum value in an array
function find_maximum(arr)
    return maximum(arr)
end

# Function to calculate minimum value in an array
function find_minimum(arr)
    return minimum(arr)
end

# Function to calculate standard deviation of an array
function calculate_std(arr)
    n = length(arr)
    mean_val = calculate_mean(arr)
    variance = sum((x - mean_val)^2 for x in arr) / n
    return sqrt(variance)
end

# Example usage
println("Basic Array Operations in Julia")
println("="^30)

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

println("\nOperations:")
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Maximum: ", find_maximum(sample_array))
println("Minimum: ", find_minimum(sample_array))
println("Standard Deviation: ", calculate_std(sample_array))

# Test with another array
another_array = [2.5, 4.7, 1.2, 8.9, 5.3]
println("\nAnother array: ", another_array)
println("Sum: ", calculate_sum(another_array))
println("Mean: ", calculate_mean(another_array))
println("Maximum: ", find_maximum(another_array))
println("Minimum: ", find_minimum(another_array))
println("Standard Deviation: ", calculate_std(another_array))