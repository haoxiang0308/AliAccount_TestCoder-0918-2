open System
open System.IO

// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x > 0) // Фильтруем положительные числа
    |> List.map (fun x -> x * x)     // Возводим в квадрат
    |> List.sort                     // Сортируем по возрастанию

[<EntryPoint>]
let main argv =
    let inputNumbers = [ -2; 5; -1; 3; 8; 0; -5; 10 ]
    let processedNumbers = processNumbers inputNumbers

    printfn "Исходный список: %A" inputNumbers
    printfn "Обработанный список: %A" processedNumbers

    // Генерируем случайное имя файла
    let randomFileName = Path.GetRandomFileName() + ".txt"
    let filePath = Path.Combine(Directory.GetCurrentDirectory(), randomFileName)

    // Сохраняем результат в файл
    File.WriteAllText(filePath, sprintf "Обработанный список: %A" processedNumbers)
    printfn "Результат сохранен в файл: %s" filePath

    0 // Возвращаем код завершения