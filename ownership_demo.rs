// Rust Ownership Demonstration
// This code shows how Rust's ownership system works

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile-time error:
    // println!("s1: {}", s1); // Error: value borrowed here after move
    println!("s2: {}", s2); // This works fine
    
    // Example 2: Function ownership transfer
    println!("\n=== Example 2: Function Ownership Transfer ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3 is moved into the function
    // s3 is no longer valid here
    
    let x = 5;
    makes_copy(x); // x is copied (i32 implements Copy trait)
    println!("x is still valid after function call: {}", x); // This works
    
    // Example 3: Functions that return values and ownership
    println!("\n=== Example 3: Functions Returning Ownership ===");
    let s4 = gives_ownership(); // Function gives ownership to s4
    println!("String from function: {}", s4);
    
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 gets ownership
    println!("Returned string: {}", s6);
    
    // Example 4: Borrowing to avoid taking ownership
    println!("\n=== Example 4: Borrowing (References) ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // Pass a reference, not ownership
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid
    
    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s8 = String::from("hello");
    println!("Before modification: {}", s8);
    change(&mut s8); // Pass a mutable reference
    println!("After modification: {}", s8);
    
    // Example 6: Multiple immutable or single mutable borrow rules
    println!("\n=== Example 6: Borrowing Rules ===");
    let mut s9 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s9;
    let r2 = &s9;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now a mutable reference (this would be allowed only after r1 and r2 go out of scope)
    let r3 = &mut s9;
    println!("r3: {}", r3);
    
    // Example 7: Dangling references prevention
    println!("\n=== Example 7: Prevention of Dangling References ===");
    let s10 = no_dangle(); // This works - the string is moved out of the function
    println!("Successfully got string: {}", s10);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (Copy types like integers)
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but nothing special happens (i32 implements Copy)
}

// Function that gives ownership to the caller
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // Return ownership to the caller
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to the caller
}

// Function that calculates length by borrowing (using a reference)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
} // s goes out of scope, but nothing happens since it doesn't own the underlying data

// Function that modifies a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
} // The mutable reference goes out of scope

// Function that returns a string to avoid dangling reference
fn no_dangle() -> String {
    let s = String::from("no dangling reference here");
    s // Move the string out of the function instead of returning a reference to local data
}