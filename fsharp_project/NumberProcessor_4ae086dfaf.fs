// Program.fs
// Программа для обработки списка чисел на F#

// Функция для обработки списка: фильтрация четных чисел и возведение в квадрат
let processNumbers (numbers: int list) : int list =
    numbers
    |> List.filter (fun x -> x % 2 = 0) // Оставляем только четные числа
    |> List.map (fun x -> x * x)        // Возводим каждое число в квадрат

// Основная точка входа в программу
[<EntryPoint>]
let main argv =
    // Исходный список чисел
    let inputList = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
    
    // Обрабатываем список
    let resultList = processNumbers inputList
    
    // Выводим результаты
    printfn "Исходный список: %A" inputList
    printfn "Обработанный список (четные числа в квадрате): %A" resultList
    
    // Возвращаем код завершения
    0