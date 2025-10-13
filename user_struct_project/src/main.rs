use std::fs::File;
use std::io::Write;
use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};

// Define the User struct
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Create a new instance of the User struct
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Generate a random file name
    let random_file_name: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect::<String>()
        + ".txt"; // Adding a .txt extension for clarity

    // Serialize the user data (in a simple string format for this example)
    let user_data = format!("Name: {}, Age: {}", user.name, user.age);

    // Write the user data to the file with the random name
    let mut file = File::create(&random_file_name).expect("Unable to create file");
    file.write_all(user_data.as_bytes()).expect("Unable to write data");

    println!("User struct created: {:?}", user);
    println!("Data saved to file: {}", random_file_name);
}