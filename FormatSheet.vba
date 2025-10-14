Sub FormatSheet()
    '
    ' FormatSheet Macro
    ' Formats the active sheet with a title, headers, and basic styling.
    '

    ' Set the title in cell A1
    Range("A1").Value = "Monthly Sales Report"
    Range("A1").Font.Bold = True
    Range("A1").Font.Size = 16
    Range("A1").Interior.Color = RGB(79, 129, 189)
    Range("A1").Font.Color = RGB(255, 255, 255)
    Range("A1").HorizontalAlignment = xlCenter

    ' Set the headers in row 3
    Range("A3").Value = "Product"
    Range("B3").Value = "Q1 Sales"
    Range("C3").Value = "Q2 Sales"
    Range("D3").Value = "Q3 Sales"
    Range("E3").Value = "Q4 Sales"
    
    ' Format the headers
    Range("A3:E3").Font.Bold = True
    Range("A3:E3").Interior.Color = RGB(217, 225, 242)
    Range("A3:E3").Borders.LineStyle = xlContinuous

    ' Auto-fit the columns
    Columns("A:E").AutoFit
    
    ' Add some sample data
    Range("A4").Value = "Product A"
    Range("B4").Value = 10000
    Range("C4").Value = 12000
    Range("D4").Value = 11000
    Range("E4").Value = 13000
    
    Range("A5").Value = "Product B"
    Range("B5").Value = 8000
    Range("C5").Value = 9500
    Range("D5").Value = 10500
    Range("E5").Value = 11500
    
    ' Format the numbers as currency
    Range("B4:E5").NumberFormat = "$#,##0"
    
End Sub