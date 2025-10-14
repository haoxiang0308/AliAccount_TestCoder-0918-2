' This VBA macro formats an Excel sheet.
' It sets the font to bold for the header row (row 1),
' applies a light blue background to the header,
' and adds borders to the used range of the active sheet.

Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet ' Or specify a sheet, e.g., Worksheets("Sheet1")
    
    ' Format the header row (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(173, 216, 230) ' Light blue background
        .HorizontalAlignment = xlCenter
    End With
    
    ' Add borders to the used range of the sheet
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    MsgBox "Excel sheet formatted successfully!"
End Sub