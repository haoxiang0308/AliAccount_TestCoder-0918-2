open System

// Пример списка чисел
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Функция для обработки списка: вычисление квадратов четных чисел
let processNumbers lst =
    lst
    |> List.filter (fun x -> x % 2 = 0) // Фильтруем четные числа
    |> List.map (fun x -> x * x)       // Вычисляем квадрат

[<EntryPoint>]
let main argv =
    let processedNumbers = processNumbers numbers
    printfn "Original numbers: %A" numbers
    printfn "Processed numbers (squares of even numbers): %A" processedNumbers

    // Сохраняем результат в файл со случайным именем
    let fileName = "output_" + Guid.NewGuid().ToString("N").Substring(0, 8) + ".txt"
    use file = new System.IO.StreamWriter(fileName)
    file.WriteLine("Original numbers:")
    file.WriteLine(sprintf "%A" numbers)
    file.WriteLine("Processed numbers (squares of even numbers):")
    file.WriteLine(sprintf "%A" processedNumbers)

    printfn "Results saved to %s" fileName
    0