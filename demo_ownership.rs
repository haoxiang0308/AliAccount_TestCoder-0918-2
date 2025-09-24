fn main() {
    // 创建一个字符串，它获得了其数据的所有权
    let s1 = String::from("hello");

    // 将 s1 的值移动给 s2
    // s1 不再有效，所有权已转移
    let s2 = s1;

    // 此行会导致编译错误，因为 s1 已不再有效
    // println!("{}", s1); // 这会报错!

    // 打印 s2 是可以的
    println!("s2 = {}", s2);

    // 函数调用示例
    let s3 = String::from("world");
    takes_ownership(s3); // s3 的所有权被移动到函数内部

    // s3 在这里不再有效
    // println!("{}", s3); // 这也会报错!

    let x = 5;
    makes_copy(x); // x 被复制（因为 i32 实现了 Copy trait）

    // x 在这里仍然有效，因为它是 Copy 类型
    println!("x is still valid after function call: {}", x);
}

// 这个函数获取一个 String 的所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string 在这里离开作用域并被丢弃
}

// 这个函数接收一个 Copy 类型的值
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer 在这里离开作用域，但因为是 Copy 类型，所以没有影响
}