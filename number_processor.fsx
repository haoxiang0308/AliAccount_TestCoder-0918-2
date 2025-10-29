// F# Program to Process a List of Numbers

// Define a list of numbers to process
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 11; 12; 13; 14; 15]

// Function to filter even numbers
let filterEvens lst = 
    lst |> List.filter (fun x -> x % 2 = 0)

// Function to square each number
let squareNumbers lst =
    lst |> List.map (fun x -> x * x)

// Function to calculate the sum of numbers
let sumNumbers lst =
    lst |> List.sum

// Function to find the maximum number
let maxNumber lst =
    lst |> List.max

// Function to find the minimum number
let minNumber lst =
    lst |> List.min

// Function to calculate the average
let average lst =
    let sum = lst |> List.sum
    let count = lst |> List.length
    if count > 0 then float sum / float count
    else 0.0

// Function to get only numbers greater than a specific value
let numbersGreaterThan lst threshold =
    lst |> List.filter (fun x -> x > threshold)

// Main processing
printfn "Original list: %A" numbers
printfn "Even numbers: %A" (filterEvens numbers)
printfn "Squared numbers: %A" (squareNumbers numbers)
printfn "Sum: %d" (sumNumbers numbers)
printfn "Maximum: %d" (maxNumber numbers)
printfn "Minimum: %d" (minNumber numbers)
printfn "Average: %.2f" (average numbers)
printfn "Numbers greater than 10: %A" (numbersGreaterThan numbers 10)

// Additional processing: calculate factorial of each number (for smaller numbers)
let factorial n =
    if n <= 1 then 1
    else [2..n] |> List.fold (*) 1

let smallNumbers = numbers |> List.filter (fun x -> x <= 10)
printfn "Factorials of numbers <= 10: %A" (smallNumbers |> List.map factorial)