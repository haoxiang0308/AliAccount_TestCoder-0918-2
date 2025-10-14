Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro formats the active Excel sheet with a title, headers, and basic styling.
    '

    ' Set the title in cell A1
    Range("A1").Value = "Monthly Sales Report"
    Range("A1").Font.Bold = True
    Range("A1").Font.Size = 16
    Range("A1").Interior.Color = RGB(79, 129, 189)
    Range("A1").Font.Color = RGB(255, 255, 255)
    Range("A1:D1").Merge
    Range("A1").HorizontalAlignment = xlCenter

    ' Add headers in row 3
    Range("A3").Value = "Product"
    Range("B3").Value = "Q1 Sales"
    Range("C3").Value = "Q2 Sales"
    Range("D3").Value = "Q3 Sales"

    ' Format headers
    Range("A3:D3").Font.Bold = True
    Range("A3:D3").Interior.Color = RGB(217, 225, 242)
    Range("A3:D3").HorizontalAlignment = xlCenter

    ' Add some sample data in row 4
    Range("A4").Value = "Widget A"
    Range("B4").Value = 15000
    Range("C4").Value = 18000
    Range("D4").Value = 21000

    Range("A5").Value = "Widget B"
    Range("B5").Value = 12000
    Range("C5").Value = 14500
    Range("D5").Value = 17000

    ' Format data range
    Range("A4:D5").Borders.LineStyle = xlContinuous
    Range("A4:D5").NumberFormat = "$#,##0"

    ' Auto-fit columns
    Columns("A:D").AutoFit

    MsgBox "Excel sheet formatted successfully!"
End Sub