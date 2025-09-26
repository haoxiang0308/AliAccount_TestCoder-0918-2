Sub FormatSheet()
    ' Set the name of the worksheet you want to format
    Dim ws As Worksheet
    Set ws = ActiveSheet ' Or use Worksheets("Sheet1") if you want a specific sheet

    ' Format headers in row 1
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(0, 100, 200) ' Blue background
        .Font.Color = RGB(255, 255, 255)   ' White font
    End With

    ' Auto-fit all columns
    ws.Columns.AutoFit

    ' Format the used range border
    ws.UsedRange.Borders.LineStyle = xlContinuous

    ' Set the number format for columns A and B to be numeric with 2 decimal places
    ws.Columns("A:B").NumberFormat = "0.00"

    ' Add a title in cell A1 and merge it across the top
    Dim headerCount As Integer
    headerCount = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    ws.Range(ws.Cells(1, 1), ws.Cells(1, headerCount)).Merge
    ws.Cells(1, 1).Value = "FORMATTED REPORT"
    ws.Cells(1, 1).HorizontalAlignment = xlCenter
    ws.Cells(1, 1).VerticalAlignment = xlCenter
    ws.Cells(1, 1).Font.Size = 14
End Sub