// F# Program to Process a List of Numbers
open System

// Define a list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Function to calculate the sum of the list
let calculateSum list =
    List.sum list

// Function to calculate the average of the list
let calculateAverage list =
    let sum = calculateSum list
    let count = List.length list
    if count = 0 then 0.0 else float sum / float count

// Main processing logic
let sum = calculateSum numbers
let average = calculateAverage numbers

// Print the results
printfn "Numbers: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average