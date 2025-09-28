open System

// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x > 0)  // Оставить только положительные числа
    |> List.map (fun x -> x * x)      // Возвести в квадрат
    |> List.sort                      // Отсортировать по возрастанию

let numbers = [ -2; 5; -1; 3; 8; 0; 4; -5; 7 ]

let processedNumbers = processNumbers numbers

// Генерация случайного имени файла
let random = Random()
let fileName = sprintf "output_%d.txt" (random.Next(1000, 9999))

// Сохранение результата в файл
let content = sprintf "Original: %A\nProcessed: %A" numbers processedNumbers
System.IO.File.WriteAllText(fileName, content)

printfn "Результат обработки сохранен в файл: %s" fileName
printfn "Обработанные числа: %A" processedNumbers
