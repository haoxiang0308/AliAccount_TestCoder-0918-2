Function SumCells(rng As Range) As Double
    ' This function calculates the sum of all numeric values in a given range.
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