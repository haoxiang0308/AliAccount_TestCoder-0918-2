# Basic Array Operations in Julia
# This script demonstrates common array operations like sum and mean

using Statistics

# Function to calculate the sum of an array
function array_sum(arr)
    return sum(arr)
end

# Function to calculate the mean of an array
function array_mean(arr)
    return mean(arr)
end

# Function to calculate both sum and mean
function array_stats(arr)
    s = array_sum(arr)
    m = array_mean(arr)
    return s, m
end

# Example usage
println("Basic Array Operations in Julia")
println("==============================")

# Create sample arrays
array1 = [1, 2, 3, 4, 5]
array2 = [10.5, 20.3, 15.7, 8.9, 12.1]
array3 = rand(1:100, 10)  # Generate 10 random integers between 1 and 100

println("Array 1: ", array1)
sum1, mean1 = array_stats(array1)
println("Sum: ", sum1, ", Mean: ", mean1)
println()

println("Array 2: ", array2)
sum2, mean2 = array_stats(array2)
println("Sum: ", sum2, ", Mean: ", mean2)
println()

println("Array 3 (Random): ", array3)
sum3, mean3 = array_stats(array3)
println("Sum: ", sum3, ", Mean: ", mean3)
println()

# Additional operations
println("Additional Operations")
println("-------------------")
println("Maximum value in Array 1: ", maximum(array1))
println("Minimum value in Array 2: ", minimum(array2))
println("Standard deviation of Array 3: ", std(array3))