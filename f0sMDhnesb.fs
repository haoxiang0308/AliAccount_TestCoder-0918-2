// F# Program to process a list of numbers
// Filters even numbers and squares them

let processNumbers (numbers: int list) : int list =
    numbers
    |> List.filter (fun x -> x % 2 = 0) // Filter even numbers
    |> List.map (fun x -> x * x)        // Square them

[<EntryPoint>]
let main argv =
    let inputList = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    let result = processNumbers inputList
    
    printfn "Input list: %A" inputList
    printfn "Processed list (even numbers squared): %A" result
    
    0 // Return success code