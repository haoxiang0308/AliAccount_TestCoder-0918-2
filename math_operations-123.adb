-- math_operations.adb: Тело пакета Ada для математических операций

package body Math_Operations is

   -- Реализация функции сложения
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   -- Реализация функции вычитания
   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   -- Реализация функции умножения
   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   -- Реализация функции деления
   function Divide(A, B : Integer) return Integer is
   begin
      return A / B;
   end Divide;

   -- Реализация процедуры возведения в квадрат
   procedure Square(X : in out Integer) is
   begin
      X := X * X;
   end Square;

end Math_Operations;