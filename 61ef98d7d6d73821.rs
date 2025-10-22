struct User {
    name: String,
    age: u32,
}

fn main() {
    // Пример создания экземпляра структуры
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };
    
    println!("User: {}, Age: {}", user.name, user.age);
}