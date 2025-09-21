# Basic Array Operations in Julia

# Create sample arrays
arr1 = [1, 2, 3, 4, 5]
arr2 = [10, 20, 30, 40, 50]
arr3 = [1.5, 2.7, 3.2, 4.8, 5.1]

println("Sample arrays:")
println("arr1: ", arr1)
println("arr2: ", arr2)
println("arr3: ", arr3)

# Sum operations
sum_arr1 = sum(arr1)
sum_arr2 = sum(arr2)
sum_arr3 = sum(arr3)

println("\nSum operations:")
println("Sum of arr1: ", sum_arr1)
println("Sum of arr2: ", sum_arr2)
println("Sum of arr3: ", sum_arr3)

# Mean operations
mean_arr1 = sum(arr1) / length(arr1)
mean_arr2 = sum(arr2) / length(arr2)
mean_arr3 = sum(arr3) / length(arr3)

# Using built-in mean function (requires Statistics package)
using Statistics

mean_arr1_builtin = mean(arr1)
mean_arr2_builtin = mean(arr2)
mean_arr3_builtin = mean(arr3)

println("\nMean operations:")
println("Mean of arr1 (manual calculation): ", mean_arr1)
println("Mean of arr2 (manual calculation): ", mean_arr2)
println("Mean of arr3 (manual calculation): ", mean_arr3)
println("Mean of arr1 (using Statistics.mean): ", mean_arr1_builtin)
println("Mean of arr2 (using Statistics.mean): ", mean_arr2_builtin)
println("Mean of arr3 (using Statistics.mean): ", mean_arr3_builtin)

# Additional operations
println("\nAdditional operations:")
println("Length of arr1: ", length(arr1))
println("Maximum value in arr2: ", maximum(arr2))
println("Minimum value in arr3: ", minimum(arr3))