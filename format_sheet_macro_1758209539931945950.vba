Sub FormatExcelSheet()
    ' This macro formats the active Excel sheet
    
    ' Format the header row
    With Range("A1:D1")
        .Font.Bold = True
        .Font.Size = 12
        .Interior.Color = RGB(200, 200, 200)
        .Borders.LineStyle = xlContinuous
    End With
    
    ' Auto-fit columns
    Columns("A:D").AutoFit
    
    ' Format data range
    With Range("A2:D100")
        .Borders.LineStyle = xlContinuous
        .HorizontalAlignment = xlCenter
    End With
    
    ' Add title
    Range("A1").Value = "Sales Data"
    Range("B1").Value = "Q1"
    Range("C1").Value = "Q2"
    Range("D1").Value = "Q3"
    
    ' Add sample data
    Dim i As Integer
    For i = 2 To 10
        Range("A" & i).Value = "Product " & i - 1
        Range("B" & i).Value = Int(Rnd() * 1000) + 100
        Range("C" & i).Value = Int(Rnd() * 1000) + 100
        Range("D" & i).Value = Int(Rnd() * 1000) + 100
    Next i
    
    MsgBox "Sheet formatting complete!"
End Sub