% Prolog predicate to check if a number is even
% even(X) succeeds if X is an even number

even(X) :-
    X mod 2 =:= 0.

% Example usage:
% ?- even(4).  % succeeds
% ?- even(5).  % fails