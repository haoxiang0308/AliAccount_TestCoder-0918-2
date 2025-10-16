open System
open System.IO

// Function to process a list of numbers (example: calculate squares)
let processNumbers numbers =
    numbers |> List.map (fun x -> x * x)

// Generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let randomPart = String(Array.init 10 (fun _ -> 
        char (random.Next(97, 123)))) // a-z characters
    sprintf "%s%s" randomPart extension

// Example list of numbers to process
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers numbers

// Generate a random filename
let fileName = generateRandomFileName ".txt"

// Save the processed numbers to the file
let content = sprintf "Original numbers: %A\nProcessed numbers (squares): %A" numbers processedNumbers
File.WriteAllText(fileName, content)

printfn "Processed numbers saved to file: %s" fileName
printfn "Original numbers: %A" numbers
printfn "Processed numbers (squares): %A" processedNumbers