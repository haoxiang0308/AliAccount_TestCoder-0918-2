// Rust所有权概念演示

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    {
        let s = String::from("hello"); // s 获得所有权
        println!("s = {}", s);
        // s 在这里离开作用域，其值被丢弃
    } // s 的内存被自动释放

    // 2. 移动语义示例
    println!("\n=== 移动语义示例 ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1 的所有权被移动到 s2，s1 不再有效
        // println!("{}", s1); // 这行会报错，因为 s1 已经被移动
        println!("s2 = {}", s2);
    }

    // 3. 克隆示例
    println!("\n=== 克隆示例 ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // 创建一个完全独立的副本
        println!("s1 = {}, s2 = {}", s1, s2); // 两个变量都有效
    }

    // 4. 函数所有权示例
    println!("\n=== 函数所有权示例 ===");
    {
        let s = String::from("hello");
        takes_ownership(s); // s 的所有权被转移到函数中
        // println!("{}", s); // 这行会报错，因为 s 已经被移动

        let x = 5;
        makes_copy(x); // i32 实现了 Copy trait，所以 x 被复制而不是移动
        println!("x is still valid: {}", x); // x 仍然有效
    }

    // 5. 返回值所有权示例
    println!("\n=== 返回值所有权示例 ===");
    {
        let s1 = String::from("hello");
        let (s2, len) = calculate_length(s1); // s1 的所有权被转移，但通过元组返回
        println!("The length of '{}' is {}.", s2, len);
    }

    // 6. 引用和借用示例
    println!("\n=== 引用和借用示例 ===");
    {
        let s = String::from("hello");
        let len = calculate_length_ref(&s); // 通过引用借用，不转移所有权
        println!("The length of '{}' is {}.", s, len); // s 仍然有效
    }
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string 在这里离开作用域，值被丢弃
}

// 函数进行复制（适用于实现了 Copy trait 的类型）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer 在这里离开作用域，但因为是 Copy 类型，所以只是复制
}

// 函数获取所有权并返回所有权
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len(); // len() 返回字符串的长度
    (s, length) // 返回元组，包含字符串和其长度
}

// 函数借用引用（不获取所有权）
fn calculate_length_ref(s: &String) -> usize {
    s.len() // 通过引用访问，不获取所有权
} // 这里不释放内存，因为 s 是引用