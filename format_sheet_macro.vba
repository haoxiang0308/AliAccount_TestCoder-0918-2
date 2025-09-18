Sub FormatSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Clear any existing formatting
    ws.Cells.ClearFormats
    
    ' Add headers
    ws.Range("A1").Value = "ID"
    ws.Range("B1").Value = "Name"
    ws.Range("C1").Value = "Department"
    ws.Range("D1").Value = "Salary"
    
    ' Format headers
    With ws.Range("A1:D1")
        .Font.Bold = True
        .Font.Size = 12
        .Interior.Color = RGB(200, 200, 200)
        .Borders(xlEdgeBottom).LineStyle = xlContinuous
    End With
    
    ' Add some sample data
    ws.Range("A2").Value = "1"
    ws.Range("B2").Value = "John Doe"
    ws.Range("C2").Value = "Sales"
    ws.Range("D2").Value = "50000"
    
    ws.Range("A3").Value = "2"
    ws.Range("B3").Value = "Jane Smith"
    ws.Range("C3").Value = "Marketing"
    ws.Range("D3").Value = "55000"
    
    ' Auto-fit columns
    ws.Columns("A:D").AutoFit
    
    ' Center align all cells
    ws.Range("A1:D3").HorizontalAlignment = xlCenter
    
    MsgBox "Sheet formatted successfully!"
End Sub