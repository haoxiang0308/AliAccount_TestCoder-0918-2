(* OCaml module encapsulating mathematical functions *)
module MathFunctions = struct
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
      failwith "Negative exponent not supported"
    else if exp = 0 then 
      1
    else 
      base * power base (exp - 1)

  (* Square root using Newton's method *)
  let sqrt x =
    if x < 0.0 then
      failwith "Square root of negative number"
    else if x = 0.0 then
      0.0
    else
      let rec helper guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 1e-9 then
          new_guess
        else
          helper new_guess
      in
      helper 1.0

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

  (* Prime number check *)
  let is_prime n =
    if n < 2 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check i =
        if i * i > n then true
        else if n mod i = 0 then false
        else check (i + 2)
      in
      check 3

  (* Fibonacci sequence *)
  let fibonacci n =
    if n < 0 then
      failwith "Fibonacci of negative number"
    else
      let rec fib a b i =
        if i = 0 then a
        else fib b (a + b) (i - 1)
      in
      fib 0 1 n
end

(* Example usage *)
let () =
  Printf.printf "Addition: 5 + 3 = %d\n" (MathFunctions.add 5 3);
  Printf.printf "Subtraction: 10 - 4 = %d\n" (MathFunctions.subtract 10 4);
  Printf.printf "Multiplication: 6 * 7 = %d\n" (MathFunctions.multiply 6 7);
  Printf.printf "Division: 15 / 3 = %d\n" (MathFunctions.divide 15 3);
  Printf.printf "Power: 2^8 = %d\n" (MathFunctions.power 2 8);
  Printf.printf "Square root of 16.0 = %f\n" (MathFunctions.sqrt 16.0);
  Printf.printf "Factorial of 5 = %d\n" (MathFunctions.factorial 5);
  Printf.printf "GCD of 48 and 18 = %d\n" (MathFunctions.gcd 48 18);
  Printf.printf "LCM of 4 and 6 = %d\n" (MathFunctions.lcm 4 6);
  Printf.printf "Is 17 prime? %b\n" (MathFunctions.is_prime 17);
  Printf.printf "10th Fibonacci number = %d\n" (MathFunctions.fibonacci 10)