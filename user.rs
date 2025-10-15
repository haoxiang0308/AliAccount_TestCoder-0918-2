use std::fs::File;
use std::io::Write;
use rand;
use serde::{Deserialize, Serialize};
use serde_json;

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() -> std::io::Result<()> {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_suffix = rand::random::<u64>();
    let filename = format!("user_data_{}.json", random_suffix);
    
    // Сохраняем структуру в файл в формате JSON
    let data = serde_json::to_string(&user)?;
    let mut file = File::create(&filename)?;
    file.write_all(data.as_bytes())?;
    
    println!("Структура пользователя сохранена в файл: {}", filename);
    
    Ok(())
}