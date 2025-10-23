// F# program to process a list of numbers with random filename

// Define a list of numbers to process
let numbers = [5; 12; 8; 21; 3; 17; 9; 14; 6; 11]

// Function to calculate the sum of all numbers
let sum = List.sum numbers

// Function to find all numbers greater than 10
let greaterThan10 = List.filter (fun x -> x > 10) numbers

// Function to double each number
let doubled = List.map (fun x -> x * 2) numbers

// Function to sort the list
let sorted = List.sort numbers

// Function to find the product of all numbers
let product = List.fold (*) 1 numbers

// Display the results
printfn "Original list: %A" numbers
printfn "Sum of all numbers: %d" sum
printfn "Numbers greater than 10: %A" greaterThan10
printfn "Each number doubled: %A" doubled
printfn "Sorted list: %A" sorted
printfn "Product of all numbers: %d" product

// Calculate and display average
let avg = (float sum) / (float (List.length numbers))
printfn "Average: %.2f" avg

// Find the largest and smallest numbers
let max = List.max numbers
let min = List.min numbers
printfn "Largest number: %d" max
printfn "Smallest number: %d" min