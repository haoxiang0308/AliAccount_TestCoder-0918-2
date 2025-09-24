fn main() {
    // --- Ownership Rules Demonstration ---

    // 1. Each value in Rust has a variable that's called its owner.
    // 2. There can only be one owner at a time.
    // 3. When the owner goes out of scope, the value will be dropped.

    println!("--- Basic Ownership Transfer ---");
    {
        // `s1` owns the String value
        let s1 = String::from("hello");
        println!("s1: {}", s1);

        // `s2` takes ownership of the String value from `s1`
        // `s1` is no longer valid after this point (it's moved).
        let s2 = s1;

        // println!("s1: {}", s1); // This would cause a compile-time error!
        println!("s2: {}", s2);
    } // `s2` goes out of scope here and is dropped.

    println!("\n--- Ownership with Functions ---");
    {
        let s3 = String::from("world");
        println!("s3 before function call: {}", s3);

        // `takes_ownership` takes ownership of `s3`
        takes_ownership(s3);

        // println!("s3 after function call: {}", s3); // This would cause a compile-time error!
    }

    println!("\n--- Return Values and Ownership ---");
    {
        // `gives_ownership` creates a String and transfers ownership to `s4`
        let s4 = gives_ownership();
        println!("s4 after function return: {}", s4);

        // `takes_and_gives_back` takes ownership of `s4` and then returns it
        let s5 = takes_and_gives_back(s4);
        println!("s5 after second function: {}", s5);
        // `s5` is now the owner. The original value from `gives_ownership` has moved again.
    } // `s5` goes out of scope here and is dropped.
}

// This function takes ownership of the String passed to it.
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // `some_string` goes out of scope here and is dropped.
}

// This function creates a String and gives ownership to the caller.
fn gives_ownership() -> String {
    String::from("hello from function")
}

// This function takes ownership of a String and then returns it.
fn takes_and_gives_back(a_string: String) -> String {
    println!("Function received: {}", a_string);
    a_string // Return the ownership to the caller
}