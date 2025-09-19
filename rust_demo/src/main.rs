// This program demonstrates Rust's ownership concept.
// It shows move semantics, borrowing, and mutable borrowing.

fn main() {
    // 1. Ownership and Move Semantics
    println!("--- Ownership and Move ---");
    let s1 = String::from("hello"); // s1 owns the string
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile-time error
    println!("s2 owns the string: {}", s2);

    // 2. Clone for Deep Copy
    println!("\n--- Clone (Deep Copy) ---");
    let s3 = String::from("world");
    let s4 = s3.clone(); // Creates a deep copy
    println!("s3: {}, s4: {}", s3, s4); // Both s3 and s4 are valid

    // 3. Copy trait for stack-only data
    println!("\n--- Copy Trait ---");
    let x = 5;
    let y = x; // x is copied because i32 implements Copy
    println!("x: {}, y: {}", x, y); // Both x and y are valid

    // 4. Borrowing (Immutable References)
    println!("\n--- Borrowing (Immutable References) ---");
    let s5 = String::from("borrowing");
    let len = calculate_length(&s5); // s5 is borrowed, not moved
    println!("The length of '{}' is {}.", s5, len); // s5 is still valid here

    // 5. Mutable Borrowing
    println!("\n--- Mutable Borrowing ---");
    let mut s6 = String::from("hello");
    println!("Before change: {}", s6);
    change(&mut s6); // Pass a mutable reference
    println!("After change: {}", s6);

    // 6. Multiple Immutable References
    println!("\n--- Multiple Immutable References ---");
    let s7 = String::from("immutable");
    let r1 = &s7; // immutable reference 1
    let r2 = &s7; // immutable reference 2
    println!("r1: {}, r2: {}", r1, r2);

    // 7. Mixing Mutable and Immutable References (This would cause an error)
    println!("\n--- Mixing References ---");
    let mut s8 = String::from("mixed");
    let r3 = &s8; // immutable reference
    // let r4 = &mut s8; // This would be an error: cannot borrow `s8` as mutable because it is also borrowed as immutable
    println!("Immutable reference r3: {}", r3);
    // println!("Mutable reference r4 would go here if it were allowed");
}

fn calculate_length(s: &String) -> usize { // s is a reference to a String
    s.len()
} // s goes out of scope, but nothing happens because it does not own the String

fn change(s: &mut String) { // s is a mutable reference to a String
    s.push_str(", world!");
}