// Rust Ownership Demonstration
// This code shows the core concepts of ownership in Rust

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 2. Function ownership transfer
    println!("\n=== Function Ownership Transfer ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile error!

    let x = 5;
    makes_copy(x); // x is copied (i32 implements Copy trait)
    println!("x is still valid after function call: {}", x);

    // 3. Return values and scope
    println!("\n=== Return Values and Scope ===");
    let s4 = gives_ownership(); // Function gives ownership to s4
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 gets ownership
    println!("s4: {}, s6: {}", s4, s6);

    // 4. References and borrowing
    println!("\n=== References and Borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // &s7 creates a reference to s7
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid

    // 5. Mutable references
    println!("\n=== Mutable References ===");
    let mut s8 = String::from("hello");
    println!("Before modification: {}", s8);
    change(&mut s8); // Pass mutable reference
    println!("After modification: {}", s8);

    // 6. Multiple references rules
    println!("\n=== Reference Rules ===");
    let mut s9 = String::from("hello");
    
    {
        let r1 = &mut s9; // Mutable reference
        println!("Inside scope with mutable reference: {}", r1);
    } // r1 goes out of scope here
    
    let r2 = &s9; // Now we can have an immutable reference
    println!("Immutable reference: {}", r2);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (Copy trait)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope here, but since i32 implements Copy, nothing special happens
}

// Function that gives ownership back
fn gives_ownership() -> String {
    String::from("hello from function")
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership of the string
}

// Function that calculates length using a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len()
    // s is a reference, so it doesn't get dropped when this function ends
}

// Function that modifies a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
    // No ownership transfer here, just modifying through the reference
}