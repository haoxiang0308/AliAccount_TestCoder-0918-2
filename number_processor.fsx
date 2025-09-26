// F# Script for processing a list of numbers
let processNumbers lst =
    lst |> List.map (fun x -> x * x)

let numbers = [1; 2; 3; 4; 5]
let result = processNumbers numbers

printfn "Original list: %A" numbers
printfn "Processed list (squared): %A" result

// Save the result to a file with a random name
let random = System.Random()
let fileName = sprintf "results_%d.txt" random.Next()
System.IO.File.WriteAllText(fileName, (sprintf "%A" result))
printfn "Results saved to %s" fileName