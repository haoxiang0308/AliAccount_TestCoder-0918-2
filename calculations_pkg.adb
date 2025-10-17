package body Calculations_Pkg is

   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Division_By_Zero;
      end if;
      return A / B;
   end Divide;

   function Power(Base, Exponent : Integer) return Integer is
      Result : Integer := 1;
      Abs_Exponent : Natural := Exponent;
   begin
      if Exponent < 0 then
         raise Negative_Exponent;
      end if;
      
      for I in 1..Abs_Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;

   function Modulo(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Division_By_Zero;
      end if;
      return A mod B;
   end Modulo;

end Calculations_Pkg;