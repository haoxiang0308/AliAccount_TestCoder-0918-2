use serde::{Serialize};
use std::fs::File;
use std::io::Write;
use rand::Rng;

#[derive(Serialize)]
struct User {
    name: String,
    age: u8,
}

fn main() {
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let mut rng = rand::thread_rng();
    let random_filename = format!("user_data_{}.json", rng.gen::<u32>());

    // Сериализуем структуру в JSON
    let json_string = serde_json::to_string(&user).expect("Ошибка сериализации");

    // Сохраняем JSON в файл
    let mut file = File::create(&random_filename).expect("Ошибка создания файла");
    file.write_all(json_string.as_bytes()).expect("Ошибка записи в файл");

    println!("Структура User сохранена в файл: {}", random_filename);
}
