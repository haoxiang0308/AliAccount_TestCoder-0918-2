use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::{distributions::Alphanumeric, Rng};

// Define the User struct
#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Create a new user instance
    let user = User {
        name: "Alice".to_string(),
        age: 30,
    };

    // Generate a random file name
    let random_file_name: String = rand::thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect::<String>()
        + ".json";

    // Serialize the user struct to JSON
    let user_json = serde_json::to_string(&user).unwrap();

    // Write the JSON string to the randomly named file
    let mut file = File::create(&random_file_name)?;
    file.write_all(user_json.as_bytes())?;
    file.flush()?;

    println!("User struct saved to file: {}", random_file_name);
    Ok(())
}