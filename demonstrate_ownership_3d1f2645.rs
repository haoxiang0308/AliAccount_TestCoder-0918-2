// Rust 所有权概念演示

fn main() {
    println!("=== Rust 所有权概念演示 ===\n");

    // 1. 所有权基本规则：每个值都有一个所有者
    println!("1. 所有权基本规则");
    let s = String::from("hello"); // s 是 "hello" 的所有者
    println!("   s = {}", s);
    // 当 s 离开作用域时，它会自动被丢弃（内存被释放）

    // 2. 移动 (Move) 语义
    println!("\n2. 移动 (Move) 语义");
    let s1 = String::from("world");
    let s2 = s1; // s1 的所有权被移动到 s2
    // println!("{}", s1); // 这行会报错，因为 s1 已不再拥有数据
    println!("   s2 = {} (s1 的所有权已转移给 s2)", s2);

    // 3. 克隆 (Clone) - 深拷贝
    println!("\n3. 克隆 (Clone) - 深拷贝");
    let s3 = String::from("rust");
    let s4 = s3.clone(); // 创建数据的深拷贝
    println!("   s3 = {}, s4 = {} (两者独立)", s3, s4);

    // 4. Copy trait - 栈上数据的复制
    println!("\n4. Copy trait - 栈上数据的复制");
    let x = 5;
    let y = x; // i32 实现了 Copy trait，x 仍然有效
    println!("   x = {}, y = {} (x 仍然可用)", x, y);

    // 5. 所有权与函数
    println!("\n5. 所有权与函数");
    let s5 = String::from("function");
    println!("   调用前: s5 = {}", s5);
    takes_ownership(s5); // s5 的所有权转移到函数中
    // println!("{}", s5); // 这行会报错

    let s6 = String::from("borrow");
    println!("   调用前: s6 = {}", s6);
    borrows(&s6); // 借用 s6，不转移所有权
    println!("   调用后: s6 = {} (仍然可用)", s6);

    // 6. 可变借用
    println!("\n6. 可变借用");
    let mut s7 = String::from("mutable");
    println!("   修改前: s7 = {}", s7);
    change(&mut s7);
    println!("   修改后: s7 = {}", s7);

    // 7. 悬垂引用示例（注释掉，因为不会编译）
    println!("\n7. 悬垂引用（Rust 编译器防止此类错误）");
    println!("   Rust 不允许返回指向局部变量的引用");
    // let reference = dangle(); // 这不会编译

    println!("\n=== 演示完成 ===");
}

// 这个函数获取 String 的所有权
fn takes_ownership(some_string: String) {
    println!("   函数内: some_string = {}", some_string);
    // some_string 在这里离开作用域并被丢弃
}

// 这个函数借用一个引用，不获取所有权
fn borrows(some_string: &String) {
    println!("   函数内: some_string = {}", some_string);
    // 不获取所有权，调用者仍保留所有权
}

// 这个函数可变地借用并修改字符串
fn change(some_string: &mut String) {
    some_string.push_str(" modified");
}

// 这个函数会产生悬垂引用（不会编译）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s // 错误：s 在函数结束时被丢弃，返回的引用将指向无效内存
// }
