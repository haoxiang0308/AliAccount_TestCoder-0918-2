// Rust Ownership Demonstration
// This code shows how Rust's ownership system works with examples

fn main() {
    println!("=== Rust Ownership Demonstration ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("s1 is no longer valid after the move\n");

    // Example 2: Ownership with functions
    println!("2. Ownership with Functions:");
    let s3 = String::from("world");
    println!("Before function call - s3 = {}", s3);
    
    take_ownership(s3); // s3 is moved into the function
    // println!("s3 = {}", s3); // This would cause a compile error!
    
    let x = 5; // integers are Copy types, so they behave differently
    println!("Before function call - x = {}", x);
    make_copy(x); // x is copied, not moved
    println!("After function call - x = {}", x); // This works fine
    println!();

    // Example 3: Functions that return values
    println!("3. Functions that Return Values:");
    let s4 = String::from("hello");
    println!("Original s4 = {}", s4);
    
    let s5 = gives_ownership(s4); // s4 is moved to the function, and returned value is assigned to s5
    // s4 is no longer valid here
    println!("After function call, s5 = {}", s5);
    println!("s4 is no longer valid after being passed to function\n");

    // Example 4: References and borrowing
    println!("4. References and Borrowing:");
    let s6 = String::from("Rust");
    let len = calculate_length(&s6); // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here
    println!("s6 is still valid because we borrowed it\n");

    // Example 5: Mutable references
    println!("5. Mutable References:");
    let mut s7 = String::from("Hello");
    println!("Before mutation: {}", s7);
    change(&mut s7); // Pass a mutable reference
    println!("After mutation: {}", s7);
    println!();

    // Example 6: Multiple immutable references or one mutable reference
    println!("6. Reference Rules:");
    let mut s8 = String::from("test");
    
    {
        let r1 = &s8; // immutable reference
        let r2 = &s8; // another immutable reference
        println!("With immutable references - r1: {}, r2: {}", r1, r2);
    } // r1 and r2 go out of scope
    
    let r3 = &mut s8; // now we can have a mutable reference
    println!("With mutable reference - r3: {}", r3);
    println!("Reference rules prevent data races at compile time\n");

    println!("=== End of Ownership Demonstration ===");
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a Copy type (like integers)
fn make_copy(some_integer: i32) {
    println!("Function received a copy of: {}", some_integer);
    // some_integer goes out of scope, but since i32 is Copy, nothing special happens
}

// Function that takes a String and returns one
fn gives_ownership(some_string: String) -> String {
    println!("Function received ownership of: {}", some_string);
    some_string // Return ownership to the caller
}

// Function that takes a reference to a String (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // We can use s but we don't own it
} // s goes out of scope, but since we don't own it, nothing happens

// Function that modifies a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // Modify the original string
}