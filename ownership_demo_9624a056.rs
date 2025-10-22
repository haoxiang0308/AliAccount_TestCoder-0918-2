// Rust 所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权转移到s2，s1不再有效
    
    // 下面这行会报错，因为s1已经被移动
    // println!("{}", s1); 
    
    println!("s2 = {}", s2);

    // 2. 克隆（深拷贝）
    println!("\n=== 克隆（深拷贝）===");
    let s3 = String::from("world");
    let s4 = s3.clone(); // 创建s3的深拷贝，s3和s4都有效
    
    println!("s3 = {}, s4 = {}", s3, s4);

    // 3. 函数参数的所有权
    println!("\n=== 函数参数的所有权 ===");
    let s5 = String::from("ownership");
    takes_ownership(s5); // s5的所有权转移到函数内部
    
    // s5在此处不再有效
    let x = 5;
    makes_copy(x); // 传递拷贝，x仍然有效
    println!("x is still valid: {}", x);

    // 4. 返回值和作用域
    println!("\n=== 返回值和作用域 ===");
    let s6 = gives_ownership(); // 函数返回值的所有权转移给s6
    println!("s6 = {}", s6);
    
    let s7 = String::from("test");
    let s8 = takes_and_gives_back(s7); // 传入值并返回，所有权转移给s8
    println!("s8 = {}", s8);

    // 5. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s9 = String::from("hello");
    let len = calculate_length(&s9); // 传递引用，不转移所有权
    println!("The length of '{}' is {}.", s9, len);
    
    // 6. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s10 = String::from("hi");
    println!("Before change: {}", s10);
    change(&mut s10); // 传递可变引用
    println!("After change: {}", s10);
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在此处离开作用域，值被丢弃
}

// 函数进行拷贝（适用于Copy类型的值）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在此处离开作用域，但i32实现了Copy，所以会被复制
}

// 函数返回值，转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回值的所有权转移给调用者
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权给调用者
}

// 使用引用（借用）而不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len() // 通过引用访问值，不获取所有权
} // s离开作用域，但不释放引用的值

// 修改可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}