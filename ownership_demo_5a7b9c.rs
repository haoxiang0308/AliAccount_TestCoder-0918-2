fn main() {
    // --- Ownership Rules Demonstration ---

    // 1. Each value in Rust has a variable that's called its owner.
    // 2. There can only be one owner at a time.
    // 3. When the owner goes out of scope, the value will be dropped.

    println!("--- Basic Ownership Transfer ---");
    {
        // `s1` owns the String value
        let s1 = String::from("hello");
        println!("Initial owner s1: {}", s1);

        // `s2` takes ownership of the String value from `s1`
        // `s1` is no longer valid after this point (it's moved)
        let s2 = s1;

        // println!("s1 is now invalid: {}", s1); // This would cause a compile-time error!
        println!("s2 is the new owner: {}", s2);
    } // `s2` goes out of scope here, and the String is dropped.

    println!("\n--- Ownership with Functions ---");
    {
        let s3 = String::from("world");
        println!("Before function call, s3: {}", s3);

        // Ownership of the value in `s3` is moved into the function `takes_ownership`
        takes_ownership(s3);

        // println!("s3 is invalid after the function call: {}", s3); // This would cause a compile-time error!
    }

    println!("\n--- Functions Returning Ownership ---");
    {
        let s4 = String::from("Rust");
        println!("Before function, s4: {}", s4);

        // The function call returns ownership of a new value, which is assigned to `s5`
        let s5 = gives_ownership(s4);
        println!("After function, s5 (received ownership): {}", s5);

        // `s4` is no longer valid here as it was moved into `gives_ownership`.
    }

    println!("\n--- References and Borrowing ---");
    {
        let s6 = String::from("Borrowed");
        println!("Original string s6: {}", s6);

        // `len` borrows a reference to `s6`. It does not take ownership.
        let length = calculate_length(&s6);
        println!("The length of '{}' is {}.", s6, length);

        // `s6` is still valid here because we only borrowed it.
        println!("s6 is still valid after borrowing: {}", s6);
    }

    println!("\n--- Mutable Borrowing ---");
    {
        let mut s7 = String::from("Hi");
        println!("Before mutable borrow: {}", s7);

        // Pass a mutable reference to the function
        change_string(&mut s7);
        println!("After mutable borrow: {}", s7);
    }
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received ownership of: {}", some_string);
    // `some_string` goes out of scope here, and the memory is freed.
}

// Function that gives ownership of a new String
fn gives_ownership() -> String {
    let some_string = String::from("from function");
    some_string // The value is moved out of this function
}

// Function that calculates length by borrowing a reference
fn calculate_length(s: &String) -> usize {
    s.len() // We can use `s`, but we don't own it.
    // `s` goes out of scope here, but since it doesn't own the value, nothing happens to the original.
}

// Function that modifies a string through a mutable reference
fn change_string(s: &mut String) {
    s.push_str(", World!");
    // The original string is modified.
}