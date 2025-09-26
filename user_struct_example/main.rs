use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use uuid::Uuid;

#[derive(Serialize, Deserialize, Debug)]
struct Пользователь {
    имя: String,
    возраст: u32,
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let пользователь = Пользователь {
        имя: "Алексей".to_string(),
        возраст: 30,
    };

    // Генерация случайного UUID для имени файла
    let uuid = Uuid::new_v4();
    let filename = format!("user_data_{}.json", uuid);

    // Сериализация и запись в файл
    let data = serde_json::to_string_pretty(&пользователь)?;
    let mut file = File::create(&filename)?;
    file.write_all(data.as_bytes())?;
    file.flush()?;

    println!("Данные пользователя сохранены в файл: {}", filename);
    Ok(())
}