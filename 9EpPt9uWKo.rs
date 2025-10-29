// Rust Ownership Demo
// This program demonstrates the core concepts of ownership in Rust

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // s1 is moved to s2, so s1 is no longer valid
    let s2 = s1;  // Ownership is transferred from s1 to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!();

    // 2. Function ownership transfer
    println!("2. Function Ownership Transfer:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);
    
    // The string is moved into the function
    take_ownership(s3);
    // s3 is no longer valid here
    
    let x = 5;
    println!("Before function call, x = {}", x);
    
    // x is copied (not moved) because i32 implements Copy trait
    make_copy(x);
    println!("After function call, x = {}", x); // x is still valid
    println!();

    // 3. Returning ownership
    println!("3. Returning Ownership:");
    let s4 = String::from("hello");
    println!("s4 = {}", s4);
    
    let s5 = take_and_return_ownership(s4);  // s4 is moved to the function and s5 receives the return value
    // s4 is no longer valid here
    println!("s5 (returned from function) = {}", s5);
    println!();

    // 4. References and borrowing
    println!("4. References and Borrowing:");
    let s6 = String::from("Rust");
    let len = calculate_length(&s6);  // Pass a reference, not the value itself
    println!("The length of '{}' is {}.", s6, len);  // s6 is still valid
    println!();

    // 5. Mutable references
    println!("5. Mutable References:");
    let mut s7 = String::from("Hello");
    println!("Before mutation: {}", s7);
    change_string(&mut s7);  // Pass a mutable reference
    println!("After mutation: {}", s7);
    println!();

    // 6. Multiple references rules
    println!("6. Reference Rules:");
    let mut s8 = String::from("ownership");
    
    {
        let r1 = &mut s8;  // Mutable borrow
        println!("r1 (mutable borrow): {}", r1);
    } // r1 goes out of scope here, so we can make a new borrow
    
    let r2 = &s8;  // Immutable borrow
    let r3 = &s8;  // Another immutable borrow
    println!("r2 and r3 (immutable borrows): {}, {}", r2, r3);
    println!();
}

// Function that takes ownership of a string
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (not move) because i32 implements Copy
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but nothing happens since i32 implements Copy
}

// Function that takes ownership and returns it
fn take_and_return_ownership(some_string: String) -> String {
    println!("Received and will return: {}", some_string);
    some_string  // Return ownership to the calling function
}

// Function that takes a reference (borrows) the string
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't take ownership
}          // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that takes a mutable reference
fn change_string(some_string: &mut String) {
    some_string.push_str(", World!");  // This modifies the original string
}