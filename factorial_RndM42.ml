let rec factorial n =
  if n <= 1 then
    1
  else
    n * factorial (n - 1)

let () =
  let result = factorial 5 in
  print_int result;
  print_newline ();
  let result = factorial 0 in
  print_int result;
  print_newline ()