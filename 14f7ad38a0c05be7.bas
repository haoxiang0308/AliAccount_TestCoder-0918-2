Attribute VB_Name = "vba_sum_function"
' Функция для вычисления суммы ячеек
Function SumCells(rng As Range) As Double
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

' Альтернативная функция с переменным числом аргументов
Function AddNumbers(ParamArray values() As Variant) As Double
    Dim i As Integer
    Dim total As Double
    
    total = 0
    For i = LBound(values) To UBound(values)
        If IsNumeric(values(i)) Then
            total = total + values(i)
        End If
    Next i
    
    AddNumbers = total
End Function