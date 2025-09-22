// F# Program to Process a List of Numbers
// This program demonstrates basic list processing in F#

open System

// Sample list of numbers
let numbers = [10; 25; 3; 47; 15; 8; 92; 33; 6; 50]

// Function to calculate sum of numbers
let calculateSum lst = List.sum lst

// Function to calculate average of numbers
let calculateAverage lst = List.average (List.map float lst)

// Function to find maximum number
let findMax lst = List.max lst

// Function to process the list and display results
let processNumbers lst =
    let sum = calculateSum lst
    let avg = calculateAverage lst
    let max = findMax lst
    
    printfn "Numbers: %A" lst
    printfn "Sum: %d" sum
    printfn "Average: %.2f" avg
    printfn "Maximum: %d" max

// Main execution
[<EntryPoint>]
let main argv =
    processNumbers numbers
    0 // Return success code