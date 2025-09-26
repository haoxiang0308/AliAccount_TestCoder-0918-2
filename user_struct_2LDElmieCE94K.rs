// Определение структуры User
struct User {
    name: String,
    age: u32,
}

// Пример использования структуры
fn main() {
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    println!("Имя: {}, Возраст: {}", user.name, user.age);
}