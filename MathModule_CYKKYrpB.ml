(* OCaml module encapsulating mathematical functions *)
module MathFunctions = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y
  
  (* Power function *)
  let power base exponent = base ** exponent
  
  (* Square root function *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else Stdlib.sqrt x
  
  (* Absolute value *)
  let abs x = if x >= 0.0 then x else -. x
  
  (* Factorial function *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n
  
  (* Greatest Common Divisor *)
  let gcd a b =
    let rec gcd_aux a b =
      if b = 0 then a
      else gcd_aux b (a mod b)
    in
    gcd_aux (abs a) (abs b)
  
  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else (abs (a * b)) / (gcd a b)
  
  (* Check if a number is prime *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisors i =
        if i * i > n then true
        else if n mod i = 0 then false
        else check_divisors (i + 2)
      in
      check_divisors 3
  
  (* Fibonacci sequence *)
  let fibonacci n =
    let rec fib_iter a b i =
      if i = 0 then a
      else fib_iter b (a + b) (i - 1)
    in
    if n < 0 then failwith "Fibonacci of negative number"
    else fib_iter 0 1 n
  
  (* Constants *)
  let pi = 3.141592653589793238
  let e = 2.718281828459045235
end