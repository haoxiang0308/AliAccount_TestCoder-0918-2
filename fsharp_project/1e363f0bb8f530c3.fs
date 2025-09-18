/// Module containing functions for mathematical operations
module MathOperations

    /// Computes the square of a number
    /// 
    /// ## Parameters
    /// - 'x' - The number to square
    /// 
    /// ## Returns
    /// The square of the input number
    /// 
    /// ## Example
    ///     let result = square 5
    ///     // result = 25
    let square x = x * x

// Example usage
let result1 = MathOperations.square 5
printfn "The square of 5 is %d" result1

let result2 = MathOperations.square -3
printfn "The square of -3 is %d" result2

let result3 = MathOperations.square 0
printfn "The square of 0 is %d" result3