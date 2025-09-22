Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format the header row (assuming headers are in row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200) ' Light gray background
        .HorizontalAlignment = xlCenter
    End With
    
    ' Format data columns (assuming data starts from column B)
    Dim lastCol As Long
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    Dim i As Long
    For i = 2 To lastCol
        If IsNumeric(ws.Cells(2, i).Value) Then
            ws.Columns(i).NumberFormat = "#,##0.00" ' Format as number with 2 decimal places
        End If
    Next i
    
    ' Auto-fit columns for better readability
    ws.Columns("A:" & Split(Cells(1, lastCol).Address, "$")(1)).AutoFit
End Sub