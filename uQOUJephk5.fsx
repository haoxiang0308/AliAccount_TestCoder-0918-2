// Программа на F# для обработки списка чисел
// Вычисляет сумму и среднее значение

let processNumbers (numbers: int list) =
    let sum = List.sum numbers
    let average = (float sum) / (float (List.length numbers))
    (sum, average)

// Пример использования
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
let (sum, average) = processNumbers numbers

printfn "Список чисел: %A" numbers
printfn "Сумма: %d" sum
printfn "Среднее значение: %f" average

// Сохраняем результаты в файл
let result = sprintf "Сумма: %d\nСреднее значение: %f\n" sum average
System.IO.File.WriteAllText("result.txt", result)