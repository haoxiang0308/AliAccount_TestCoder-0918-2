open System

// Function to process a list of numbers: calculate sum, count, and filter evens
let processNumbers numbers =
    let sum = List.sum numbers
    let count = List.length numbers
    let evens = List.filter (fun x -> x % 2 = 0) numbers
    (sum, count, evens)

[<EntryPoint>]
let main argv =
    let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    let total, numCount, evenNumbers = processNumbers numbers

    printfn "Original list: %A" numbers
    printfn "Sum: %d" total
    printfn "Count: %d" numCount
    printfn "Evens: %A" evenNumbers

    // Save results to a file with a random name
    let fileName = "results_" + (Guid.NewGuid().ToString()) + ".txt"
    let content = sprintf "Original list: %A\nSum: %d\nCount: %d\nEvens: %A" numbers total numCount evenNumbers
    System.IO.File.WriteAllText(fileName, content)
    printfn "Results saved to %s" fileName

    0 // Return success code