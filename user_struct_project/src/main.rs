use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Define the User struct
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Create a new instance of User
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Generate a random filename based on the current timestamp
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards")
        .as_nanos();
    let filename = format!("user_data_{}.txt", now);

    // Write the user data to the file
    let mut output_file = File::create(&filename).expect("Could not create file");
    writeln!(output_file, "Name: {}", user.name).expect("Could not write name");
    writeln!(output_file, "Age: {}", user.age).expect("Could not write age");

    println!("User data written to file: {}", filename);
}