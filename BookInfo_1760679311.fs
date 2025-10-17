// F#记录类型定义图书信息
type Book = {
    Id: int
    Title: string
    Author: string
    ISBN: string
    PublicationYear: int
    Genre: string
    Price: decimal
    Publisher: string option
}

// 示例：创建几个图书实例
let book1 = {
    Id = 1
    Title = "F#入门经典"
    Author = "李四"
    ISBN = "978-0987654321"
    PublicationYear = 2022
    Genre = "编程语言"
    Price = 79.90m
    Publisher = Some "技术出版社"
}

let book2 = {
    Id = 2
    Title = "函数式编程原理"
    Author = "王五"
    ISBN = "978-1122334455"
    PublicationYear = 2023
    Genre = "计算机科学"
    Price = 65.50m
    Publisher = None
}

// 打印图书信息的函数
let printBook book =
    printfn "书本信息:"
    printfn "  ID: %d" book.Id
    printfn "  书名: %s" book.Title
    printfn "  作者: %s" book.Author
    printfn "  ISBN: %s" book.ISBN
    printfn "  出版年份: %d" book.PublicationYear
    printfn "  类型: %s" book.Genre
    printfn "  价格: ¥%.2f" book.Price
    match book.Publisher with
    | Some pub -> printfn "  出版社: %s" pub
    | None -> printfn "  出版社: 未知"
    printfn ""

// 测试打印函数
printBook book1
printBook book2