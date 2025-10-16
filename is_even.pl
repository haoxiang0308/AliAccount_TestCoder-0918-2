% Prolog predicate to check if a number is even
is_even(N) :-
    integer(N),          % Ensure N is an integer
    N mod 2 =:= 0.       % Check if remainder when divided by 2 is 0