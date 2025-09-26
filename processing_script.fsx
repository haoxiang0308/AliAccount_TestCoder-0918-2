// F# Script для обработки списка чисел
// Фильтрует четные числа, возводит их в квадрат и суммирует

let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

let processedNumbers =
    numbers
    |> List.filter (fun x -> x % 2 = 0)  // Фильтр четных
    |> List.map (fun x -> x * x)         // Возведение в квадрат
    |> List.sum                          // Сумма

printfn "Оригинальный список: %A" numbers
printfn "Сумма квадратов четных чисел: %d" processedNumbers

// Сохранение результата в файл со случайным именем
open System
open System.IO

let random = Random()
let fileName = sprintf "result_%d.txt" random.Next

let content = sprintf "Сумма квадратов четных чисел из %A равна %d" numbers processedNumbers
File.WriteAllText(fileName, content)

printfn "Результат сохранен в файл: %s" fileName