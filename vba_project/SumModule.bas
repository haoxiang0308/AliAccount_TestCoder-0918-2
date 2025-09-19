Attribute VB_Name = "Module1"
Function SumCells(rng As Range) As Double
    ' Функция для вычисления суммы ячеек в диапазоне
    Dim cell As Range
    Dim total As Double
    
    total = 0
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

Sub TestSumCells()
    ' Тестовая процедура для проверки функции SumCells
    Dim result As Double
    result = SumCells(Selection)
    MsgBox "Сумма выделенных ячеек: " & result
End Sub