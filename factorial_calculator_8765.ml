(* Recursive factorial function in OCaml *)
let rec factorial n =
  if n <= 1 then 1
  else n * factorial (n - 1)

(* Test the function with multiple values *)
let () =
  let test_values = [0; 1; 3; 5; 10] in
  List.iter (fun n -> 
    Printf.printf "Factorial of %d is %d\n" n (factorial n)
  ) test_values