-- Ada package specification for mathematical operations
-- File: c1eb8173_math_pkg.ads

package Math_Pkg is

   function Add(A, B : Integer) return Integer;
   -- Returns the sum of A and B

   function Subtract(A, B : Integer) return Integer;
   -- Returns the difference of A and B (A - B)

   function Multiply(A, B : Integer) return Integer;
   -- Returns the product of A and B

   function Divide(A, B : Integer) return Float;
   -- Returns the quotient of A and B (A / B)
   -- Raises Constraint_Error if B is zero

   function Power(Base : Integer; Exponent : Natural) return Integer;
   -- Returns Base raised to the power of Exponent

   function Factorial(N : Natural) return Natural;
   -- Returns the factorial of N

   function Modulo(A, B : Integer) return Integer;
   -- Returns A mod B
   -- Raises Constraint_Error if B is zero

end Math_Pkg;