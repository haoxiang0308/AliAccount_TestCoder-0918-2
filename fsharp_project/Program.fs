open System

// Пример программы на F# для обработки списка чисел
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Функция для вычисления квадрата числа
let square x = x * x

// Функция для фильтрации четных чисел
let isEven x = x % 2 = 0

// Применяем фильтрацию и преобразование к списку
let processedNumbers = 
    numbers
    |> List.filter isEven
    |> List.map square

// Выводим результат
printfn "Оригинальный список: %A" numbers
printfn "Четные числа, возведенные в квадрат: %A" processedNumbers

// Сохраняем результат в файл со случайным именем
let fileName = sprintf "output_%d.txt" (DateTime.Now.Ticks % 1000000L)
use file = new System.IO.StreamWriter(fileName)
file.WriteLine("Результат обработки списка:")
file.WriteLine(sprintf "%A" processedNumbers)
printfn "Результат сохранен в файл: %s" fileName