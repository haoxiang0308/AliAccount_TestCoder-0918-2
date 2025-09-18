Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Auto fit rows and columns
    ws.Rows.AutoFit
    ws.Columns.AutoFit
    
    ' Format header row
    With ws.Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200)
        .Borders.LineStyle = xlContinuous
    End With
    
    ' Format all cells with borders
    ws.UsedRange.Borders.LineStyle = xlContinuous
    
    ' Center align all cells
    ws.UsedRange.HorizontalAlignment = xlCenter
    
    ' Apply alternating row colors
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(240, 240, 240)
        Else
            ws.Rows(i).Interior.Color = RGB(255, 255, 255)
        End If
    Next i
    
    MsgBox "Sheet formatting complete!"
End Sub