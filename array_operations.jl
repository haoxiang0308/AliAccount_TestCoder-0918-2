# Basic Array Operations in Julia

# Function to calculate the sum of an array
function array_sum(arr)
    return sum(arr)
end

# Function to calculate the mean of an array
function array_mean(arr)
    return mean(arr)
end

# Function to demonstrate array operations
function demonstrate_operations()
    # Create sample arrays
    arr1 = [1, 2, 3, 4, 5]
    arr2 = [10, 20, 30, 40, 50]
    arr3 = [1.5, 2.7, 3.2, 4.8, 5.1]
    
    println("Array Operations Demonstration")
    println("="^30)
    
    # Display arrays
    println("Array 1: ", arr1)
    println("Array 2: ", arr2)
    println("Array 3: ", arr3)
    println()
    
    # Calculate and display sums
    println("Sum of Array 1: ", array_sum(arr1))
    println("Sum of Array 2: ", array_sum(arr2))
    println("Sum of Array 3: ", array_sum(arr3))
    println()
    
    # Calculate and display means
    println("Mean of Array 1: ", array_mean(arr1))
    println("Mean of Array 2: ", array_mean(arr2))
    println("Mean of Array 3: ", array_mean(arr3))
    println()
    
    # Additional operations
    println("Additional Operations")
    println("-"^20)
    println("Maximum value in Array 2: ", maximum(arr2))
    println("Minimum value in Array 3: ", minimum(arr3))
    println("Length of Array 1: ", length(arr1))
end

# Run the demonstration
demonstrate_operations()