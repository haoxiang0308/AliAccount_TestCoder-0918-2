-- math_operations.ads
-- Пакет Ada для базовых математических операций

package Math_Operations is

   -- Функция для сложения двух целых чисел
   function Add(A, B : Integer) return Integer;

   -- Функция для вычитания двух целых чисел
   function Subtract(A, B : Integer) return Integer;

   -- Функция для умножения двух целых чисел
   function Multiply(A, B : Integer) return Integer;

   -- Функция для деления двух целых чисел (деление нацело)
   function Divide(A, B : Integer) return Integer
      with Pre => B /= 0; -- Предусловие: делитель не равен нулю

   -- Процедура для вычисления факториала
   procedure Factorial(N : Integer; Result : out Long_Long_Integer)
      with Pre => N >= 0; -- Предусловие: N неотрицательное

end Math_Operations;