open System
open System.IO

// Função para gerar um nome de arquivo aleatório
let generateRandomFileName extension =
    let random = Random()
    let randomString = String.init 10 (fun _ -> char (random.Next(97, 123))) // letras minúsculas
    sprintf "%s%s" randomString extension

// Função para processar dados usando pipeline
let processDataAndSave data =
    data
    |> List.map (fun x -> x * 2)  // Dobrar os valores
    |> List.filter (fun x -> x > 10)  // Filtrar valores maiores que 10
    |> List.sort  // Ordenar
    |> List.map string  // Converter para string
    |> String.concat "\n"  // Juntar com quebras de linha
    |> fun content ->
        let fileName = generateRandomFileName ".txt"
        File.WriteAllText(fileName, content)
        printfn "Dados processados salvos no arquivo: %s" fileName
        fileName

// Exemplo de uso
let sampleData = [1; 3; 5; 6; 8; 9; 12; 15; 18; 20]
let fileName = processDataAndSave sampleData
printfn "Processamento concluído. Arquivo gerado: %s" fileName