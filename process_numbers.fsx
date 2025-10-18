open System
open System.IO

// Function to process a list of numbers (example: calculate sum, average, and square each number)
let processNumbers numbers =
    let sum = List.sum numbers
    let avg = List.average (List.map float numbers)
    let squared = List.map (fun x -> x * x) numbers
    (sum, avg, squared)

// Example list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let (sum, avg, squared) = processNumbers numbers

// Generate a random filename
let random = Random()
let randomFileName = sprintf "output_%d.txt" (random.Next(100000, 999999))

// Create output content
let outputContent = 
    sprintf "Original numbers: %A\nSum: %d\nAverage: %f\nSquared numbers: %A" 
            numbers sum avg squared

// Write to the file
File.WriteAllText(randomFileName, outputContent)

printfn "Numbers processed and saved to %s" randomFileName
printfn "Sum: %d" sum
printfn "Average: %f" avg
printfn "Squared numbers: %A" squared