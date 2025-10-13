open System

// Исходный список чисел
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Функция для обработки списка: вычисление квадратов четных чисел
let processNumbers lst =
    lst
    |> List.filter (fun x -> x % 2 = 0) // Фильтруем четные числа
    |> List.map (fun x -> x * x)        // Вычисляем квадраты

// Обрабатываем список
let processedNumbers = processNumbers numbers

// Выводим результат в консоль
printfn "Исходный список: %A" numbers
printfn "Четные числа, возведенные в квадрат: %A" processedNumbers

// Сохраняем результат в строку
let resultString = sprintf "Исходный список: %A\r\nЧетные числа, возведенные в квадрат: %A\r\n" numbers processedNumbers

// Генерируем случайное имя файла
let random = Random()
let fileName = sprintf "results_%d.txt" random.Next

// Сохраняем результат в файл
System.IO.File.WriteAllText(fileName, resultString)

printfn "Результаты сохранены в файл: %s" fileName
