' VBA function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range of cells and returns their sum
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Loop through each cell in the range and add its value to the total
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative VBA function that accepts multiple ranges as parameters
Function SumMultipleRanges(ParamArray ranges() As Variant) As Double
    Dim i As Integer
    Dim rng As Range
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Loop through each range passed as parameter
    For i = LBound(ranges) To UBound(ranges)
        Set rng = ranges(i)
        ' Loop through each cell in the current range
        For Each cell In rng
            If IsNumeric(cell.Value) Then
                total = total + cell.Value
            End If
        Next cell
    Next i
    
    SumMultipleRanges = total
End Function

' Subroutine to demonstrate how to use the function
Sub ExampleUsage()
    ' Example of how to use the SumCells function
    Dim result As Double
    result = SumCells(Range("A1:A10"))
    MsgBox "Sum of A1:A10 is: " & result
End Sub