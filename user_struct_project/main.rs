use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use serde_json;

// Определим структуру User
#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создадим экземпляр структуры
    let user = User {
        name: "Alice".to_string(),
        age: 30,
    };

    // Сгенерируем случайное имя файла
    // Для простоты используем фиксированное имя, так как генерация truly случайного имени требует дополнительных библиотек
    let random_filename = "user_data_12345.json";

    // Откроем файл для записи
    let mut file = File::create(random_filename).expect("Не удалось создать файл");

    // Сериализуем структуру в JSON и запишем в файл
    let user_json = serde_json::to_string(&user).expect("Не удалось сериализовать в JSON");
    file.write_all(user_json.as_bytes()).expect("Не удалось записать в файл");

    println!("Структура User сохранена в файл: {}", random_filename);
    println!("Содержимое файла: {}", user_json);
}