(* OCaml module for mathematical functions *)
module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then 
      failwith "Division by zero"
    else 
      x / y

  (* Power function for integers *)
  let rec power base exp =
    if exp < 0 then
      failwith "Negative exponent not supported for integer power"
    else if exp = 0 then
      1
    else
      base * power base (exp - 1)

  (* Square root approximation using Newton's method *)
  let sqrt x =
    if x < 0.0 then
      failwith "Square root of negative number"
    else if x = 0.0 then
      0.0
    else
      let rec improve guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 1e-10 then
          new_guess
        else
          improve new_guess
      in
      improve 1.0

  (* Factorial function *)
  let factorial n =
    if n < 0 then
      failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* Greatest Common Divisor *)
  let rec gcd a b =
    if b = 0 then abs a
    else gcd b (a mod b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)

  (* Check if a number is prime *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisor d =
        if d * d > n then true
        else if n mod d = 0 then false
        else check_divisor (d + 2)
      in
      check_divisor 3

  (* Absolute value *)
  let abs_value x = if x < 0 then -x else x
end