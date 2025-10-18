// Rust Ownership Demo
// This program demonstrates the core ownership concepts in Rust:
// 1. Each value has a single owner
// 2. When the owner goes out of scope, the value is dropped
// 3. Move semantics (not copy)
// 4. Borrowing (immutable and mutable)

fn main() {
    // 1. Basic ownership
    println!("=== Basic Ownership ===");
    {
        let s = String::from("hello"); // s is the owner of the string
        println!("Value: {}", s);
        // s goes out of scope here, and the string is automatically freed
    } // s is dropped here

    // 2. Move semantics (transferring ownership)
    println!("\n=== Move Semantics ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 3. Moving ownership in functions
    println!("\n=== Moving Ownership to Functions ===");
    let s3 = String::from("world");
    let len = calculate_length(s3); // ownership of s3 is moved to the function
    // println!("s3: {}", s3); // This would cause a compile error!
    println!("Length: {}", len);

    // 4. Borrowing (immutable)
    println!("\n=== Borrowing (Immutable) ===");
    let s4 = String::from("hello");
    let len2 = calculate_length_with_borrow(&s4); // s4 is borrowed (not moved)
    println!("s4: {}, Length: {}", s4, len2); // s4 is still valid here

    // 5. Borrowing (mutable)
    println!("\n=== Borrowing (Mutable) ===");
    let mut s5 = String::from("hello");
    println!("Before modification: {}", s5);
    change_string(&mut s5); // mutably borrowing s5
    println!("After modification: {}", s5);

    // 6. Multiple immutable borrows OR one mutable borrow
    println!("\n=== Borrowing Rules ===");
    let mut s6 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s6;
    let r2 = &s6;
    println!("r1: {}, r2: {}", r1, r2);
    
    // Now a mutable reference (must be the only one)
    let r3 = &mut s6;
    println!("r3: {}", r3);
    
    // 7. Dangling references prevention
    println!("\n=== Dangling Reference Prevention ===");
    let s7 = dangle_prevention();
    println!("Returned string: {}", s7);
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len() // s is dropped at the end of this function
}

// Function that borrows a reference to a String (immutable)
fn calculate_length_with_borrow(s: &String) -> usize {
    s.len() // s is just a reference, no ownership is taken
} // s goes out of scope but nothing happens since it doesn't own the data

// Function that mutably borrows a String
fn change_string(s: &mut String) {
    s.push_str(", world!"); // Modify the original string through the mutable reference
}

// Function that prevents returning a dangling reference
fn dangle_prevention() -> String {
    let s = String::from("hello");
    s // Return ownership of the string instead of a reference
}
// If we tried to return &s, it would be a dangling reference since s would be dropped