-- math_operations.adb
-- Тело пакета Ada для базовых математических операций

package body Math_Operations is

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
      return A / B;
   end Divide;

   procedure Factorial(N : Integer; Result : out Long_Long_Integer) is
      I : Integer;
   begin
      Result := 1;
      for I in 2 .. N loop
         Result := Result * Long_Long_Integer(I);
      end loop;
   end Factorial;

end Math_Operations;