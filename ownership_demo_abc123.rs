fn main() {
    // 基本所有权演示
    println!("--- 基本所有权演示 ---");
    {
        let s1 = String::from("hello"); // s1 获得 "hello" 的所有权
        println!("s1: {}", s1);

        let s2 = s1; // 所有权从 s1 转移到 s2 (s1 被移动)
        // println!("s1: {}", s1); // 这行代码会报错，因为 s1 不再有效
        println!("s2: {}", s2);
    } // s2 在这里离开作用域并被释放

    // 函数所有权传递演示
    println!("\n--- 函数所有权传递演示 ---");
    let s3 = String::from("world");
    println!("函数调用前, s3: {}", s3);
    take_ownership(s3); // s3 的所有权被传递给函数
    // println!("函数调用后, s3: {}", s3); // 这行代码会报错，因为 s3 的所有权已被转移

    let s4 = String::from("Rust");
    println!("函数调用前, s4: {}", s4);
    let s5 = change_ownership(s4); // s4 的所有权被传递给函数，并且函数返回了一个新的所有权
    println!("函数调用后, s5: {}", s5);

    // 借用演示
    println!("\n--- 借用演示 ---");
    let s6 = String::from("hello, borrowed");
    println!("借用前, s6: {}", s6);
    borrow_string(&s6); // 传递 s6 的引用，不转移所有权
    println!("借用后, s6: {}", s6); // s6 仍然有效

    let mut s7 = String::from("hello");
    println!("可变借用前, s7: {}", s7);
    mutable_borrow(&mut s7); // 传递 s7 的可变引用
    println!("可变借用后, s7: {}", s7); // s7 仍然有效，并且被修改了
}

fn take_ownership(some_string: String) {
    println!("函数内部接收到: {}", some_string);
    // some_string 在这里离开作用域并被释放
}

fn change_ownership(some_string: String) -> String {
    let new_string = format!("{}, {}", some_string, "owned");
    new_string // 返回新的所有权
}

fn borrow_string(some_string: &String) {
    println!("借用的字符串: {}", some_string);
    // 函数结束时，引用 some_string 被丢弃，但其指向的值不会被释放
}

fn mutable_borrow(some_string: &mut String) {
    some_string.push_str(", borrowed and modified");
    // 函数结束时，引用 some_string 被丢弃，但其指向的值不会被释放
}