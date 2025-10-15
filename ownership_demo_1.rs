// Rust Ownership Demo
// This program demonstrates Rust's ownership concepts including:
// - Ownership transfer
// - Borrowing (immutable and mutable)
// - Move semantics
// - String ownership

fn main() {
    // 1. Basic ownership
    println!("=== Basic Ownership ===");
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // s2 takes ownership of the data, s1 is no longer valid
    let s2 = s1;  // Move occurs here
    // println!("s1: {}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 2. Ownership with functions
    println!("\n=== Ownership with Functions ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile error!

    let x = 5; // integers are Copy types, so no move occurs
    make_copy(x); // x is copied, not moved
    println!("x is still valid after function call: {}", x);

    // 3. Return values and ownership
    println!("\n=== Return Values and Ownership ===");
    let s4 = gives_ownership(); // Function returns ownership
    println!("s4: {}", s4);
    
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 gets ownership
    println!("s6: {}", s6);
    
    // 4. References and borrowing
    println!("\n=== References and Borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // &s7 creates a reference, no ownership is transferred
    println!("The length of '{}' is {}.", s7, len);

    // 5. Mutable references
    println!("\n=== Mutable References ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // Pass mutable reference
    println!("After change: {}", s8);

    // 6. Multiple references rules
    println!("\n=== Reference Rules ===");
    let mut s9 = String::from("hello");
    
    {
        let r1 = &mut s9; // First mutable borrow
        println!("r1: {}", r1);
    } // r1 goes out of scope here, so we can make a new reference
    
    let r2 = &mut s9; // Now we can borrow again
    println!("r2: {}", r2);

    // 7. Dangling references (commented out because it won't compile)
    println!("\n=== Dangling References (would cause compile error) ===");
    // let reference_to_nothing = dangle(); // This would be a dangling reference
    let reference_to_something = no_dangle();
    println!("Got reference to: {}", reference_to_something);
}

// Function that takes ownership
fn take_ownership(some_string: String) {
    println!("This function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with Copy types
fn make_copy(some_integer: i32) {
    println!("This function received a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 is Copy, nothing special happens
}

// Function that gives ownership back
fn gives_ownership() -> String {
    String::from("hello from function")
}

// Function that takes and gives ownership back
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to caller
}

// Function that borrows (takes reference)
fn calculate_length(s: &String) -> usize { // s is a reference to a String
    s.len() // We can use s, but we don't own it
} // s goes out of scope, but since it doesn't own the value, nothing happens

// Function that mutates through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}

// This would create a dangling reference (won't compile)
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s // s goes out of scope, so we'd be returning a reference to freed memory
// }

// Correct way to return a String
fn no_dangle() -> String {
    let s = String::from("hello");
    s // Move ownership to caller
}