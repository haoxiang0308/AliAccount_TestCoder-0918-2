// F# program to process a list of numbers
open System

// Function to calculate sum of a list
let sumList lst = List.sum lst

// Function to calculate average of a list
let averageList lst = 
    if List.isEmpty lst then 0.0
    else (float (List.sum lst)) / (float (List.length lst))

// Function to find maximum value in a list
let maxList lst = 
    if List.isEmpty lst then None
    else Some (List.max lst)

// Function to find minimum value in a list
let minList lst = 
    if List.isEmpty lst then None
    else Some (List.min lst)

// Function to filter even numbers
let filterEven lst = List.filter (fun x -> x % 2 = 0) lst

// Function to filter odd numbers
let filterOdd lst = List.filter (fun x -> x % 2 <> 0) lst

// Main processing function
let processNumbers numbers =
    printfn "Original list: %A" numbers
    printfn "Sum: %d" (sumList numbers)
    printfn "Average: %.2f" (averageList numbers)
    match maxList numbers with
    | Some max -> printfn "Maximum: %d" max
    | None -> printfn "Maximum: N/A (empty list)"
    match minList numbers with
    | Some min -> printfn "Minimum: %d" min
    | None -> printfn "Minimum: N/A (empty list)"
    printfn "Even numbers: %A" (filterEven numbers)
    printfn "Odd numbers: %A" (filterOdd numbers)

// Example list of numbers to process
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25]

// Process the numbers
processNumbers numbers

// Additional example with negative numbers
printfn "\nProcessing another list with negative numbers:"
let moreNumbers = [-5; -2; 0; 3; 7; -10; 15]
processNumbers moreNumbers