Sub FormatExcelSheet()
    ' FormatExcelSheet Macro
    ' This macro formats the active Excel sheet
    
    ' Select the entire sheet
    Cells.Select
    
    ' Set the font to Arial, size 11
    With Selection.Font
        .Name = "Arial"
        .Size = 11
    End With
    
    ' Auto-fit columns and rows
    Cells.EntireColumn.AutoFit
    Cells.EntireRow.AutoFit
    
    ' Format headers (assuming first row is headers)
    Range("1:1").Select
    With Selection
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200) ' Light gray background
    End With
    
    ' Add borders to all cells
    Cells.Select
    With Selection.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Center align all cells
    Selection.HorizontalAlignment = xlCenter
    Selection.VerticalAlignment = xlCenter
    
    ' Return to cell A1
    Range("A1").Select
End Sub