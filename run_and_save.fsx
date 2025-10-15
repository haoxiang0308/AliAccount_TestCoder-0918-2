open System
open System.IO

// Function to generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let chars = Array.concat [|[| 'a'..'z' |]; [| 'A'..'Z' |]; [| '0'..'9' |]|]
    let randomPart = 
        [|1..8|] 
        |> Array.map (fun _ -> chars.[random.Next(chars.Length)]) 
        |> System.String
    sprintf "%s%s" randomPart extension

// Function to process numbers (same as in the original program)
let sumList lst = List.sum lst

let averageList lst = 
    if List.isEmpty lst then 0.0
    else (float (List.sum lst)) / (float (List.length lst))

let maxList lst = 
    if List.isEmpty lst then None
    else Some (List.max lst)

let minList lst = 
    if List.isEmpty lst then None
    else Some (List.min lst)

let filterEven lst = List.filter (fun x -> x % 2 = 0) lst

let filterOdd lst = List.filter (fun x -> x % 2 <> 0) lst

let processNumbers numbers =
    let results = [
        sprintf "Original list: %A" numbers;
        sprintf "Sum: %d" (sumList numbers);
        sprintf "Average: %.2f" (averageList numbers);
        match maxList numbers with
        | Some max -> sprintf "Maximum: %d" max
        | None -> "Maximum: N/A (empty list)";
        match minList numbers with
        | Some min -> sprintf "Minimum: %d" min
        | None -> "Minimum: N/A (empty list)";
        sprintf "Even numbers: %A" (filterEven numbers);
        sprintf "Odd numbers: %A" (filterOdd numbers)
    ]
    results

// Example lists
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25]
let moreNumbers = [-5; -2; 0; 3; 7; -10; 15]

// Process the numbers and collect results
let allResults = [
    yield! processNumbers numbers
    yield ""
    yield "Processing another list with negative numbers:"
    yield! processNumbers moreNumbers
]

// Convert results to string
let output = String.concat "\n" allResults

// Generate a random filename and save the output
let fileName = generateRandomFileName ".txt"
File.WriteAllText(fileName, output)

printfn "Output saved to file: %s" fileName
printfn "Output content:\n%s" output