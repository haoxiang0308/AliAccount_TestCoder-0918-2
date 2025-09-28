open System

// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x) // Возведение в квадрат
    |> List.filter (fun x -> x > 10) // Оставить только те, что больше 10

[<EntryPoint>]
let main argv =
    let inputNumbers = [1; 2; 3; 4; 5; 6]
    let processedNumbers = processNumbers inputNumbers
    printfn "Input: %A" inputNumbers
    printfn "Output: %A" processedNumbers
    0