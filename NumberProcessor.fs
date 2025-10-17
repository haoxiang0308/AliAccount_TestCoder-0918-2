// F# program to process a list of numbers

open System

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)
    let max = List.max numbers
    let min = List.min numbers
    let evenCount = (List.filter (fun x -> x % 2 = 0) numbers) |> List.length
    let oddCount = (List.length numbers) - evenCount
    
    (sum, average, max, min, evenCount, oddCount)

// Main program
[<EntryPoint>]
let main argv =
    let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25]

    printfn "Original list: %A" numbers

    let (sum, avg, max, min, evenCount, oddCount) = processNumbers numbers

    printfn "Sum: %d" sum
    printfn "Average: %.2f" avg
    printfn "Maximum: %d" max
    printfn "Minimum: %d" min
    printfn "Count of even numbers: %d" evenCount
    printfn "Count of odd numbers: %d" oddCount

    // Additional processing: square each number
    let squaredNumbers = List.map (fun x -> x * x) numbers
    printfn "Squared numbers: %A" squaredNumbers

    // Filter numbers greater than 5
    let filteredNumbers = List.filter (fun x -> x > 5) numbers
    printfn "Numbers greater than 5: %A" filteredNumbers

    0 // Return success code