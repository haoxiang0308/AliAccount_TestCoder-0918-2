// ownership_demo.rs
// This program demonstrates Rust's ownership concepts

fn main() {
    println!("=== Rust Ownership Demonstration ===\n");

    // 1. Ownership and move semantics
    println!("1. Ownership and Move Semantics:");
    let s1 = String::from("hello");
    println!("  s1 = {}", s1);
    
    // This moves s1 to s2 - s1 is no longer valid
    let s2 = s1;
    println!("  s2 = {} (s1 was moved to s2)", s2);
    // println!("{}", s1); // This would cause a compile error
    
    // 2. Clone (deep copy)
    println!("\n2. Cloning (Deep Copy):");
    let s3 = String::from("world");
    let s4 = s3.clone(); // Deep copy
    println!("  s3 = {}", s3);
    println!("  s4 = {} (clone of s3)", s4);
    
    // 3. Functions and ownership
    println!("\n3. Functions and Ownership:");
    let s5 = String::from("function");
    println!("  Before calling function_with_ownership: {}", s5);
    takes_ownership(s5); // s5 is moved into the function
    // println!("{}", s5); // This would cause a compile error
    
    let x = 5;
    println!("  Before calling function_with_copy: {}", x);
    makes_copy(x); // x is copied, not moved
    println!("  After calling function_with_copy: {}", x); // This works
    
    // 4. Returning values and ownership
    println!("\n4. Returning Values and Ownership:");
    let s6 = gives_ownership();
    println!("  s6 received ownership from function: {}", s6);
    
    let s7 = String::from("take and give back");
    let s8 = takes_and_gives_back(s7);
    println!("  s8 received ownership back: {}", s8);
    
    // 5. References and borrowing
    println!("\n5. References and Borrowing:");
    let s9 = String::from("borrowing");
    let len = calculate_length(&s9); // Borrowing - s9 is not moved
    println!("  The length of '{}' is {} (s9 still owns the string)", s9, len);
    
    // 6. Mutable borrowing
    println!("\n6. Mutable Borrowing:");
    let mut s10 = String::from("hello");
    println!("  Before change: {}", s10);
    change(&mut s10);
    println!("  After change: {}", s10);
    
    // 7. Multiple immutable references
    println!("\n7. Multiple Immutable References:");
    let s11 = String::from("immutable");
    let r1 = &s11;
    let r2 = &s11;
    println!("  Both references are valid: {} and {}", r1, r2);
    
    // 8. Restrictions on combining mutable and immutable references
    println!("\n8. Restrictions on References:");
    let mut s12 = String::from("restrictions");
    let r3 = &s12; // immutable reference
    let r4 = &s12; // another immutable reference
    println!("  Immutable references: {} and {}", r3, r4);
    
    let r5 = &mut s12; // mutable reference
    println!("  Mutable reference: {}", r5);
    // println!("{} and {}", r3, r4); // This would cause a compile error
}

fn takes_ownership(some_string: String) {
    println!("  Inside function: {}", some_string);
    // some_string goes out of scope here and is dropped
}

fn makes_copy(some_integer: i32) {
    println!("  Inside function: {}", some_integer);
    // some_integer goes out of scope here, but i32 implements Copy
}

fn gives_ownership() -> String {
    let some_string = String::from("returned from function");
    some_string // Moved to the calling function
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string // Moved back to the calling function
}

fn calculate_length(s: &String) -> usize {
    s.len()
    // s goes out of scope here, but since it's a reference, nothing happens
}

fn change(s: &mut String) {
    s.push_str(", world");
    // s goes out of scope here, but since it's a mutable reference, the original is modified
}