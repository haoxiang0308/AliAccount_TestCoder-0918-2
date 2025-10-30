-module(power).
-export([power/2]).

power(_, 0) ->
    1;
power(Base, Exponent) when Exponent > 0 ->
    Base * power(Base, Exponent - 1);
power(Base, Exponent) when Exponent < 0 ->
    1 / power(Base, -Exponent).