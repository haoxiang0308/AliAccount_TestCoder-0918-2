// Простая программа F# для обработки списка чисел
open System

// Функция для вычисления квадрата числа
let square x = x * x

// Основная функция
[<EntryPoint>]
let main argv =
    // Входной список чисел
    let numbers = [1; 2; 3; 4; 5]

    // Обработка списка: вычисление квадратов
    let squaredNumbers = List.map square numbers

    // Печать результата
    printfn "Исходный список: %A" numbers
    printfn "Список квадратов: %A" squaredNumbers

    0 // Код возврата