% Prolog predicate to check if a number is even
% The predicate succeeds if the number is even, fails otherwise.
is_even(N) :-
    N mod 2 =:= 0.
