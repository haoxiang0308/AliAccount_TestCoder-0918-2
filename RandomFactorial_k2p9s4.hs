-- This module provides a function to calculate the factorial of a non-negative integer.
module RandomFactorial where

-- | Calculates the factorial of a non-negative integer.
--   factorial 0 = 1
--   factorial n = n * factorial (n - 1) for n > 0
factorial :: Integer -> Integer
factorial n
  | n < 0     = error "Factorial is not defined for negative numbers"
  | n == 0    = 1
  | otherwise = n * factorial (n - 1)
