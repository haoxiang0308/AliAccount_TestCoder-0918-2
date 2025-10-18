use serde::{Deserialize, Serialize};
use std::fs::File;
use std::io::Write;
use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};

#[derive(Debug, Clone, Serialize, Deserialize)]
pub struct User {
    pub name: String,
    pub age: u32,
}

impl User {
    pub fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // Создаем экземпляр структуры User
    let user = User::new("Alice".to_string(), 30);
    
    // Генерируем случайное имя файла
    let random_string: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    let filename = format!("user_{}.json", random_string);
    
    // Сохраняем структуру в файл в формате JSON
    let file = File::create(&filename)?;
    serde_json::to_writer_pretty(file, &user)?;
    
    println!("User saved to file: {}", filename);
    Ok(())
}