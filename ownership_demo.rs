// Rust 所有权概念演示

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权转移到s2，s1不再有效
    
    // println!("{}", s1); // 这行会报错，因为s1的所有权已经转移
    println!("s2: {}", s2);

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3的所有权转移到函数中
    // println!("{}", s3); // 这行会报错，因为s3的所有权已经转移
    
    let s4 = String::from("Rust");
    let s5 = calculate_length(s4); // s4的所有权转移给函数，函数返回后转移给s5
    println!("s5: {}, length: {}", s5, s5.len());

    // 3. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s6 = String::from("borrowing");
    let len = calculate_length_ref(&s6); // 使用引用，不转移所有权
    println!("s6: {}, length: {}", s6, len); // s6仍然有效

    // 4. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s7 = String::from("hello");
    println!("原始 s7: {}", s7);
    change_string(&mut s7); // 使用可变引用修改字符串
    println!("修改后 s7: {}", s7);

    // 5. 悬垂引用示例（注释掉，因为这会产生编译错误）
    // println!("\n=== 悬垂引用（演示错误） ===");
    // let reference_to_nothing = dangle(); // 这会导致编译错误
}

// 获取所有权的函数
fn take_ownership(some_string: String) {
    println!("函数中接收到的字符串: {}", some_string);
    // 函数结束时，some_string被丢弃
}

// 获取所有权并返回所有权的函数
fn calculate_length(s: String) -> String {
    println!("计算长度的字符串: {}", s);
    s // 返回字符串，所有权转移回调用者
}

// 使用引用的函数（借用）
fn calculate_length_ref(s: &String) -> usize {
    s.len() // 返回长度，但不获取所有权
}

// 修改可变引用的函数
fn change_string(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 演示悬垂引用错误的函数（注释掉以避免编译错误）
/*
fn dangle() -> &String {
    let s = String::from("hello");
    &s // 尝试返回指向s的引用，但s在函数结束时会被丢弃
}
*/