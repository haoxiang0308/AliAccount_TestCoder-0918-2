Attribute VB_Name = "Module1"
Function SumCells(rng As Range) As Double
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function
Sub TestSumCells()
    Dim result As Double
    result = SumCells(Selection)
    MsgBox "The sum is: " & result
End Sub
