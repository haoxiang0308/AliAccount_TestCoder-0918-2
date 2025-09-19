Sub FormatSheet()

    Dim ws As Worksheet
    Set ws = ActiveSheet

    ' Format the header row
    With ws.Range("A1:D1")
        .Font.Bold = True
        .Font.Color = RGB(255, 255, 255) ' White font
        .Interior.Color = RGB(50, 50, 50) ' Dark gray background
        .HorizontalAlignment = xlCenter
    End With

    ' Format data rows
    With ws.Range("A2:D100")
        .Borders(xlInsideHorizontal).LineStyle = xlContinuous
        .Borders(xlInsideHorizontal).Weight = xlThin
        .Borders(xlInsideVertical).LineStyle = xlContinuous
        .Borders(xlInsideVertical).Weight = xlThin
    End With

    ' Auto-fit columns
    ws.Columns("A:D").AutoFit

    ' Add a title
    ws.Range("A1").Value = "Sales Data"
    ws.Range("A1:D1").Merge
    ws.Range("A1").HorizontalAlignment = xlCenter

End Sub