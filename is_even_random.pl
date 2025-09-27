% Prolog predicate to check if a number is even
is_even(N) :-
    % Check if N is an integer
    integer(N),
    % Check if the remainder of N divided by 2 is zero
    0 is N mod 2.

% Example usage:
% ?- is_even(4).
% true.
%
% ?- is_even(5).
% false.