open System

// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x > 0)  // Оставить только положительные числа
    |> List.map (fun x -> x * x)     // Возвести в квадрат
    |> List.sort                     // Отсортировать по возрастанию

[<EntryPoint>]
let main argv =
    let inputNumbers = [ -2; 3; -1; 4; 0; 5; -3; 2 ]
    let processedNumbers = processNumbers inputNumbers

    // Генерация случайного имени файла
    let random = Random()
    let fileName = sprintf "output_%d.txt" (random.Next(1000, 9999))

    // Сохранение результата в файл
    File.WriteAllLines(fileName, processedNumbers |> List.map string)

    printfn "Исходный список: %A" inputNumbers
    printfn "Обработанный список: %A" processedNumbers
    printfn "Результат сохранен в файл: %s" fileName
    0