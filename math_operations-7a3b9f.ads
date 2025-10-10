-- math_operations.ads: Определение пакета с основными математическими операциями
package Math_Operations is
   -- Функция для сложения двух целых чисел
   function Add(A, B : Integer) return Integer;

   -- Функция для вычитания двух целых чисел
   function Subtract(A, B : Integer) return Integer;

   -- Функция для умножения двух целых чисел
   function Multiply(A, B : Integer) return Integer;

   -- Функция для деления двух целых чисел (целочисленное деление)
   function Divide(A, B : Integer) return Integer;
   
   -- Функция для вычисления остатка от деления
   function Modulo(A, B : Integer) return Integer;

end Math_Operations;