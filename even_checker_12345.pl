% Prolog predicate to check if a number is even
is_even(X) :-
    X mod 2 =:= 0.

% Alternative implementation that also handles negative numbers
is_even_alt(X) :-
    0 =:= X mod 2.