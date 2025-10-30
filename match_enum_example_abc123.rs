// Define an enum to represent different types of messages
#[derive(Debug)]
enum Message {
    Quit,
    Move { x: i32, y: i32 },
    Write(String),
    ChangeColor(i32, i32, i32),
}

// Define an enum for mathematical operations
#[derive(Debug)]
enum MathOperation {
    Add(i32, i32),
    Subtract(i32, i32),
    Multiply(i32, i32),
    Divide(i32, i32),
}

fn main() {
    // Example 1: Matching different enum variants
    let msg = Message::Write(String::from("Hello, world!"));
    
    match msg {
        Message::Quit => println!("Quit message received"),
        Message::Move { x, y } => println!("Move to position ({}, {})", x, y),
        Message::Write(text) => println!("Text message: {}", text),
        Message::ChangeColor(r, g, b) => println!("Change color to RGB({}, {}, {})", r, g, b),
    }

    // Example 2: Using match with mathematical operations
    let operation = MathOperation::Add(10, 5);
    
    let result = match operation {
        MathOperation::Add(a, b) => a + b,
        MathOperation::Subtract(a, b) => a - b,
        MathOperation::Multiply(a, b) => a * b,
        MathOperation::Divide(a, b) => {
            if b != 0 { a / b } else { 
                println!("Cannot divide by zero!"); 
                0 
            }
        }
    };
    
    println!("Result of operation: {}", result);

    // Example 3: Matching with Option<T> enum
    let some_number = Some(5);
    let none_value: Option<i32> = None;

    match some_number {
        Some(n) => println!("Got a number: {}", n),
        None => println!("Got no number"),
    }

    match none_value {
        Some(n) => println!("Got a number: {}", n),
        None => println!("Got no number"),
    }

    // Example 4: Using match in a function
    let status = process_status(2);
    println!("Status: {}", status);
}

fn process_status(code: u32) -> String {
    match code {
        1 => String::from("Processing"),
        2 => String::from("Completed"),
        3 => String::from("Error"),
        _ => String::from("Unknown"), // Default case for any other value
    }
}