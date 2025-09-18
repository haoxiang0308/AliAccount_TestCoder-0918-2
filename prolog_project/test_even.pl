% Test cases for the is_even predicate

% Test with some even numbers
test_even :-
    is_even(4),
    is_even(0),
    is_even(-2).

% Test with some odd numbers
test_odd :-
    \+ is_even(3),
    \+ is_even(1),
    \+ is_even(-1).

% Run all tests
run_tests :-
    test_even,
    test_odd,
    writeln('All tests passed!').