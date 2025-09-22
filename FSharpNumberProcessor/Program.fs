// F# Program to Process a List of Numbers
// Calculates sum, average, maximum, and minimum values

let processNumbers (numbers: int list) =
    match numbers with
    | [] -> 
        printfn "The list is empty."
        (0, 0.0, 0, 0) // (sum, average, max, min)
    | _ ->
        let sum = List.sum numbers
        let average = (float sum) / (float (List.length numbers))
        let max = List.max numbers
        let min = List.min numbers
        (sum, average, max, min)

// Example list of numbers
let numbers = [10; 5; 8; 20; 3; 15; 7]

// Process the numbers
let (sum, average, max, min) = processNumbers numbers

// Display results
printfn "List of numbers: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Maximum: %d" max
printfn "Minimum: %d" min

// Additional functionality: Filter even numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
printfn "Even numbers: %A" evenNumbers

// Additional functionality: Square all numbers
let squaredNumbers = List.map (fun x -> x * x) numbers
printfn "Squared numbers: %A" squaredNumbers
