// Rust 所有权演示

fn main() {
    // 1. 变量绑定到值时获得所有权
    let s1 = String::from("hello");

    // 2. 移动语义：所有权转移
    let s2 = s1; // s1 的所有权移动到 s2，s1 不再有效

    // println!("{}", s1); // 这一行如果取消注释会报错，因为 s1 已被移动

    println!("s2 = {}", s2); // 正确：s2 拥有所有权

    // 3. 克隆：创建一个新的、独立的副本
    let s3 = s2.clone();
    println!("s2 = {}, s3 = {}", s2, s3); // s2 和 s3 都有效，拥有各自数据的所有权

    // 4. 函数所有权示例
    let s4 = String::from("world");
    takes_ownership(s4); // s4 的所有权移动到函数内部
    // println!("{}", s4); // 这一行如果取消注释会报错，因为 s4 已被移动

    let x = 5;
    makes_copy(x); // i32 实现了 Copy trait，所以这里实际是复制了值
    println!("x is still valid: {}", x); // x 仍然有效
}

// 这个函数获取 String 的所有权
fn takes_ownership(some_string: String) {
    println!("Took ownership and will print: {}", some_string);
    // some_string 离开作用域，其内存被释放
}

// 这个函数接收一个 Copy 类型的值（i32）
fn makes_copy(some_integer: i32) {
    println!("Got a copy of an integer: {}", some_integer);
    // some_integer 离开作用域，但因为是 Copy 类型，所以没有特殊操作
}