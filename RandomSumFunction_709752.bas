' VBA function to calculate the sum of cells in a range
Public Function CalculateSum(inputRange As Range) As Double
    Dim cell As Range
    Dim sumTotal As Double
    
    sumTotal = 0
    
    ' Iterate through each cell in the input range
    For Each cell In inputRange
        ' Check if the cell contains a numeric value before adding
        If IsNumeric(cell.Value) And Not IsEmpty(cell.Value) Then
            sumTotal = sumTotal + CDbl(cell.Value)
        End If
    Next cell
    
    ' Return the calculated sum
    CalculateSum = sumTotal
End Function

' Additional function to sum cells that meet a specific condition
Public Function ConditionalSum(inputRange As Range, conditionRange As Range, condition As Variant) As Double
    Dim i As Integer
    Dim j As Integer
    Dim sumTotal As Double
    Dim cell As Range
    
    sumTotal = 0
    
    ' Check if ranges have the same dimensions
    If inputRange.Rows.Count = conditionRange.Rows.Count And _
       inputRange.Columns.Count = conditionRange.Columns.Count Then
        
        i = 1
        For Each cell In conditionRange
            If Evaluate(cell.Value & condition) Then
                sumTotal = sumTotal + inputRange.Cells(i).Value
            End If
            i = i + 1
        Next cell
    Else
        MsgBox "Error: Ranges must have the same dimensions"
        ConditionalSum = 0
        Exit Function
    End If
    
    ConditionalSum = sumTotal
End Function
