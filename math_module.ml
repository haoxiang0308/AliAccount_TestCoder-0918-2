(* 数学函数模块 *)
module Math = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算两个数的最大值 *)
  let max a b = if a > b then a else b

  (* 计算两个数的最小值 *)
  let min a b = if a < b then a else b

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else ~-.x

  (* 计算阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then 0
    else fact 1 n

  (* 计算幂 *)
  let power base exp =
    let rec pow acc i =
      if i <= 0 then acc
      else pow (acc *. base) (i - 1)
    in
    if exp < 0 then 1.0 /. (pow 1.0 (~-exp))
    else pow 1.0 exp

  (* 计算两点间距离 *)
  let distance x1 y1 x2 y2 =
    sqrt (((x2 -. x1) ** 2.0) +. ((y2 -. y1) ** 2.0))

  (* 判断是否为质数 *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisor i =
        if i * i > n then true
        else if n mod i = 0 then false
        else check_divisor (i + 2)
      in
      check_divisor 3
end

(* 使用示例 *)
let () =
  Printf.printf "Square of 5: %f\n" (Math.square 5.0);
  Printf.printf "Cube of 3: %f\n" (Math.cube 3.0);
  Printf.printf "Max of 10 and 20: %d\n" (Math.max 10 20);
  Printf.printf "Min of 15 and 8: %d\n" (Math.min 15 8);
  Printf.printf "Abs of -7.5: %f\n" (Math.abs (-7.5));
  Printf.printf "Factorial of 5: %d\n" (Math.factorial 5);
  Printf.printf "2^8: %f\n" (Math.power 2.0 8);
  Printf.printf "Distance between (0,0) and (3,4): %f\n" (Math.distance 0.0 0.0 3.0 4.0);
  Printf.printf "Is 17 prime? %b\n" (Math.is_prime 17)