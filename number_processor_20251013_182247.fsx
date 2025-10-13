// Скрипт F# для обработки списка чисел
// Этот файл был сгенерирован автоматически

let numbers = [10; -5; 3; 8; 2; 9; 4; 0; -10]

printfn "Исходный список: %A" numbers

// Примеры обработки: сумма, квадраты элементов
let sum = List.sum numbers
let squares = List.map (fun x -> x * x) numbers

printfn "Сумма элементов: %d" sum
printfn "Квадраты элементов: %A" squares

// Сохранение результатов в список кортежей (оригинальное число, квадрат)
let results = List.zip numbers squares
printfn "Результаты (число, квадрат): %A" results