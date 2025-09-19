Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format the header row
    With ws.Range("A1:D1")
        .Font.Bold = True
        .Font.Size = 12
        .Interior.Color = RGB(200, 200, 200)
        .Borders.LineStyle = xlContinuous
    End With
    
    ' Auto-fit columns
    ws.Columns("A:D").AutoFit
    
    ' Add some sample data
    ws.Range("A1") = "Name"
    ws.Range("B1") = "Age"
    ws.Range("C1") = "Department"
    ws.Range("D1") = "Salary"
    
    ws.Range("A2") = "John Doe"
    ws.Range("B2") = 35
    ws.Range("C2") = "Engineering"
    ws.Range("D2") = 75000
    
    ws.Range("A3") = "Jane Smith"
    ws.Range("B3") = 28
    ws.Range("C3") = "Marketing"
    ws.Range("D3") = 65000
    
    ws.Range("A4") = "Mike Johnson"
    ws.Range("B4") = 42
    ws.Range("C4") = "Sales"
    ws.Range("D4") = 70000
    
    ' Format data rows
    With ws.Range("A2:D4")
        .Borders.LineStyle = xlContinuous
        .HorizontalAlignment = xlCenter
    End With
    
    MsgBox "Sheet formatting complete!"
End Sub