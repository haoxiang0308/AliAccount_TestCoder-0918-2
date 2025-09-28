open System

// Функция для обработки списка чисел
let processList nums =
    nums
    |> List.filter (fun x -> x > 0) // Оставить только положительные
    |> List.map (fun x -> x * x)    // Затем возвести в квадрат

[<EntryPoint>]
let main argv =
    let numbers = [2; -1; 3; 0; 4; -5; 6]
    let result = processList numbers
    printfn "Original list: %A" numbers
    printfn "Processed list (positive, then squared): %A" result
    0