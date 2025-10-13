open System
open System.IO

// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x) // Возведение в квадрат
    |> List.filter (fun x -> x > 10) // Оставить только те, что больше 10

// Входной список
let inputNumbers = [1; 2; 3; 4; 5; 6]

// Обработка
let processedNumbers = processNumbers inputNumbers

// Генерация случайного имени файла
let randomFileName = Path.GetRandomFileName() + ".txt"

// Сохранение в файл
File.WriteAllText(randomFileName, (String.concat ", " (List.map string processedNumbers))

printfn "Результаты сохранены в файл: %s" randomFileName