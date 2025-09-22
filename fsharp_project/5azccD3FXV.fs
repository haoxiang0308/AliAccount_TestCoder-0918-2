// F# Program to process a list of numbers
// File: 5azccD3FXV.fs

open System

// Function to calculate the sum of a list
let sumList lst = List.sum lst

// Function to calculate the average of a list
let avgList lst = List.average lst

// Function to find the maximum value in a list
let maxList lst = List.max lst

// Function to find the minimum value in a list
let minList lst = List.min lst

// Function to process a list and return all statistics
let processList lst =
    if List.isEmpty lst then
        printfn "The list is empty."
        (0.0, 0.0, 0.0, 0.0) // Return zeros for empty list
    else
        let sum = sumList lst
        let avg = avgList lst
        let max = maxList lst
        let min = minList lst
        (sum, avg, max, min)

// Main function
[<EntryPoint>]
let main argv =
    // Sample list of numbers to process
    let numbers = [1.0; 5.0; 3.0; 8.0; 2.0; 9.0; 4.0; 7.0; 6.0]
    
    printfn "Processing list of numbers: %A" numbers
    
    let (sum, avg, max, min) = processList numbers
    
    printfn "Sum: %f" sum
    printfn "Average: %f" avg
    printfn "Maximum: %f" max
    printfn "Minimum: %f" min
    
    // Process an empty list
    printfn "\nProcessing an empty list:"
    let emptyList: float list = []
    processList emptyList |> ignore
    
    0 // Return success code