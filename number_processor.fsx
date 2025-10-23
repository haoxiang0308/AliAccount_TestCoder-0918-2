// F# program to process a list of numbers

open System

// Function to calculate average of a list
let average list =
    if List.isEmpty list then 0.0
    else
        list |> List.sum |> float |> fun sum -> sum / float (List.length list)

// Function to find even numbers
let evens list = list |> List.filter (fun x -> x % 2 = 0)

// Function to square numbers
let squareNumbers list = list |> List.map (fun x -> x * x)

// Function to find the maximum value
let findMax list = 
    if List.isEmpty list then None
    else Some (List.max list)

// Function to find the minimum value
let findMin list = 
    if List.isEmpty list then None
    else Some (List.min list)

// Main processing function
let processNumbers numbers =
    printfn "Original list: %A" numbers
    printfn "Squared numbers: %A" (squareNumbers numbers)
    printfn "Even numbers: %A" (evens numbers)
    printfn "Average: %.2f" (average numbers)
    printfn "Maximum: %A" (findMax numbers)
    printfn "Minimum: %A" (findMin numbers)
    printfn "Count of numbers: %d" (List.length numbers)

// Example usage with a sample list
let sampleNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25]
processNumbers sampleNumbers

// Additional example with negative numbers
printfn "\n--- Processing another list with negative numbers ---"
let negativeNumbers = [-10; -5; 0; 5; 10; -3; 7; 12]
processNumbers negativeNumbers