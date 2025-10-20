// Программа на F# для обработки списка чисел
open System

// Функция для обработки списка чисел (например, вычисление суммы квадратов)
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Возводим каждое число в квадрат
    |> List.sum                   // Суммируем результаты

// Пример списка чисел
let numbers = [1; 2; 3; 4; 5]

// Обработка списка
let result = processNumbers numbers

// Вывод результата
printfn "Исходный список: %A" numbers
printfn "Сумма квадратов: %d" result

// Сохранение результата в файл
let fileName = "output_" + (DateTime.Now.ToString("yyyyMMddHHmmss")) + ".txt"
let outputContent = sprintf "Исходный список: %A\nСумма квадратов: %d" numbers result
System.IO.File.WriteAllText(fileName, outputContent)
printfn "Результат сохранен в файл: %s" fileName