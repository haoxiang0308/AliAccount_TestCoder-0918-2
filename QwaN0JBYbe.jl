# Basic Array Operations in Julia
# This script demonstrates common array operations like sum and mean

using Statistics

# Create sample arrays
array1 = [1, 2, 3, 4, 5]
array2 = [10.5, 20.3, 30.7, 40.1, 50.9]
array3 = reshape(1:12, 3, 4)  # 3x4 matrix

println("Array Operations in Julia")
println("="^30)

# Display the arrays
println("Array 1: ", array1)
println("Array 2: ", array2)
println("Array 3: ")
println(array3)

# Calculate sum of arrays
sum1 = sum(array1)
sum2 = sum(array2)
sum3 = sum(array3)

println("\nSum Operations:")
println("Sum of Array 1: ", sum1)
println("Sum of Array 2: ", sum2)
println("Sum of Array 3: ", sum3)

# Calculate mean of arrays
mean1 = mean(array1)
mean2 = mean(array2)
mean3 = mean(array3)

println("\nMean Operations:")
println("Mean of Array 1: ", mean1)
println("Mean of Array 2: ", mean2)
println("Mean of Array 3: ", mean3)

# Additional operations
println("\nAdditional Operations:")
println("Length of Array 1: ", length(array1))
println("Size of Array 3: ", size(array3))
println("Maximum value in Array 2: ", maximum(array2))
println("Minimum value in Array 2: ", minimum(array2))

# Element-wise operations
println("\nElement-wise Operations:")
println("Array 1 squared: ", array1 .^ 2)
println("Array 1 + 10: ", array1 .+ 10)