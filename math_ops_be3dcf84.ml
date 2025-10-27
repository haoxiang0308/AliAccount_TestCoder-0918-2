(* OCaml模块：封装数学函数 *)
module MathFunctions = struct
  (* 基本数学运算 *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then failwith "Division by zero"
    else x / y

  (* 幂运算 *)
  let power base exp =
    let rec pow acc n =
      if n = 0 then acc
      else pow (acc * base) (n - 1)
    in
    pow 1 exp

  (* 绝对值 *)
  let abs x = if x < 0 then -x else x

  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* 阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial is not defined for negative numbers"
    else fact 1 n

  (* 判断是否为质数 *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let limit = int_of_float (sqrt (float_of_int n)) in
      let rec check_divisor i =
        if i > limit then true
        else if n mod i = 0 then false
        else check_divisor (i + 2)
      in
      check_divisor 3

  (* 计算平方根（牛顿法） *)
  let sqrt x =
    if x < 0.0 then failwith "Square root is not defined for negative numbers"
    else
      let rec newton_guess guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess *. new_guess -. x) < 1e-10 then new_guess
        else newton_guess new_guess
      in
      if x = 0.0 then 0.0 else newton_guess 1.0

  (* 计算圆的面积 *)
  let circle_area radius = 
    let pi = 3.141592653589793238 in
    pi *. (radius *. radius)

  (* 计算圆的周长 *)
  let circle_circumference radius =
    let pi = 3.141592653589793238 in
    2.0 *. pi *. radius

  (* 计算两点之间的距离 *)
  let distance x1 y1 x2 y2 =
    sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0)

  (* 生成随机数（在指定范围内） *)
  let random_int min max =
    Random.int (max - min + 1) + min

  (* 计算斐波那契数列 *)
  let fibonacci n =
    let rec fib a b i =
      if i = 0 then a
      else fib b (a + b) (i - 1)
    in
    if n < 0 then failwith "Fibonacci is not defined for negative numbers"
    else fib 0 1 n
end

(* 使用示例 *)
let () =
  print_endline "MathFunctions 模块测试：";
  print_int (MathFunctions.add 5 3); print_newline ();
  print_int (MathFunctions.factorial 5); print_newline ();
  print_int (MathFunctions.fibonacci 10); print_newline ();
  print_float (MathFunctions.sqrt 16.0); print_newline ();
  print_endline (string_of_bool (MathFunctions.is_prime 17)); print_newline ()