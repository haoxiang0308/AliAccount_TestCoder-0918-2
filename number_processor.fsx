open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let floatNumbers = List.map float numbers
    let average = List.average floatNumbers
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    
    sprintf "Original numbers: %A\nSum: %d\nAverage: %.2f\nMax: %d\nMin: %d\nSquared values: %A\n" numbers sum average max min squared

// Create a sample list of numbers
let numbers = [1; 5; 3; 9; 2; 8; 4; 7; 6]

// Process the numbers
let result = processNumbers numbers

// Generate a random filename
let random = Random()
let randomFileName = sprintf "output_%d.txt" (random.Next(1000, 9999))

// Save the result to the file
File.WriteAllText(randomFileName, result)

printfn "Processing complete. Results saved to %s" randomFileName
printfn "%s" result