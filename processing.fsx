// Функция для обработки списка чисел
let processNumbers numbers =
    numbers
    |> List.filter (fun x -> x > 0) // Оставить только положительные
    |> List.map (fun x -> x * x)     // Возвести в квадрат
    |> List.sortDescending         // Отсортировать по убыванию

// Пример входных данных
let inputNumbers = [ -2; 5; -1; 3; 0; 8; -5; 10 ]

// Обработка
let result = processNumbers inputNumbers

// Вывод результата
printfn "Входной список: %A" inputNumbers
printfn "Результат обработки: %A" result

// Сохранение результата в файл
let fileName = System.IO.Path.GetRandomFileName() + ".txt"
System.IO.File.WriteAllText(fileName, sprintf "Результат обработки: %A" result)
printfn "Результат сохранен в файл: %s" fileName