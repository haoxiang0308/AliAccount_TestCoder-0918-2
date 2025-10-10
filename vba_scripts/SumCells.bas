Attribute VB_Name = "SumCells"
Function SumRange(rng As Range) As Double
    ' Функция для вычисления суммы ячеек в заданном диапазоне
    SumRange = Application.WorksheetFunction.Sum(rng)
End Function