Sub FillCellsUsingLoop()
    Dim i As Integer
    Dim j As Integer
    
    ' 填充A列到E列，第1行到第10行
    For i = 1 To 10
        For j = 1 To 5
            Cells(i, j).Value = "Row " & i & " Col " & j
        Next j
    Next i
    
    MsgBox "Cells filled successfully using loops!"
End Sub

Sub FillCellsWithNumbers()
    Dim i As Integer
    
    ' 在A列填充1到20的数字
    For i = 1 To 20
        Cells(i, 1).Value = i
    Next i
End Sub

Sub FillCellsInRectangle()
    Dim row As Integer
    Dim col As Integer
    
    ' 填充矩形区域：B2到F6
    For row = 2 To 6
        For col = 2 To 6
            Cells(row, col).Value = "R" & row & "C" & col
        Next col
    Next row
End Sub
