// Программа F# для фильтрации четных чисел из списка
let processNumbers (numbers: int list) : int list =
    numbers |> List.filter (fun x -> x % 2 = 0)

[<EntryPoint>]
let main argv =
    let inputList = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    let evenNumbers = processNumbers inputList
    printfn "Исходный список: %A" inputList
    printfn "Четные числа: %A" evenNumbers
    0 // Код возврата