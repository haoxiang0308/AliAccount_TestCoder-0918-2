// Программа на F# для обработки списка чисел
// Вычисляет сумму и среднее значение

// Определяем список чисел для обработки
let numbers = [10; 20; 30; 40; 50]

// Функция для вычисления суммы списка
let calculateSum list =
    List.sum list

// Функция для вычисления среднего значения списка
let calculateAverage list =
    let sum = calculateSum list
    let count = List.length list
    if count = 0 then 0.0 else (float sum) / (float count)

// Основная логика программы
let sum = calculateSum numbers
let average = calculateAverage numbers

// Выводим результаты
printfn "Список чисел: %A" numbers
printfn "Сумма чисел: %d" sum
printfn "Среднее значение: %.2f" average

// Также сохраним результаты в текстовый файл
let resultFile = "results.txt"
let resultContent = sprintf "Список чисел: %A\nСумма чисел: %d\nСреднее значение: %.2f\n" numbers sum average
System.IO.File.WriteAllText(resultFile, resultContent)
printfn "Результаты также сохранены в файл: %s" resultFile