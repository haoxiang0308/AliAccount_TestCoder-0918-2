let numbers = [5; 10; 15; 20; 25; 30; 35; 40]

// Function to calculate sum
let sum = List.sum numbers

// Function to calculate product of first 3 numbers
let product = numbers |> List.take 3 |> List.fold (*) 1

// Function to get numbers greater than average
let average = float (List.sum numbers) / float (List.length numbers)
let aboveAverage = numbers |> List.filter (fun x -> float x > average)

printfn "Original numbers: %A" numbers
printfn "Sum: %d" sum
printfn "Product of first 3: %d" product
printfn "Average: %.2f" average
printfn "Numbers above average: %A" aboveAverage
