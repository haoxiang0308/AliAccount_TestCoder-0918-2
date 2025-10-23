(* OCaml模块：封装常用数学函数 *)
module Math = struct
  (* 基础运算函数 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y
  
  (* 幂运算 *)
  let power base exp = base ** exp
  
  (* 平方根 *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x
  
  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x
  
  (* 最大值和最小值 *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y
  
  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  
  (* 反三角函数 *)
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x
  
  (* 对数函数 *)
  let log x = log x  (* 自然对数 *)
  let log10 x = log10 x  (* 以10为底的对数 *)
  
  (* 指数函数 *)
  let exp x = exp x
  
  (* 取整函数 *)
  let floor x = floor x
  let ceil x = ceil x
  
  (* 模运算 *)
  let modulo x y = 
    if y = 0.0 then 
      failwith "Modulo by zero"
    else 
      x -. y *. floor(x /. y)
  
  (* 阶乘 *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n
  
  (* 圆周率 *)
  let pi = 3.14159265358979323846
  
  (* 计算圆的面积 *)
  let circle_area radius = pi *. radius *. radius
  
  (* 计算圆的周长 *)
  let circle_circumference radius = 2.0 *. pi *. radius
  
  (* 计算两点间距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0)
  
  (* 角度转弧度 *)
  let degrees_to_radians deg = deg *. pi /. 180.0
  
  (* 弧度转角度 *)
  let radians_to_degrees rad = rad *. 180.0 /. pi
end