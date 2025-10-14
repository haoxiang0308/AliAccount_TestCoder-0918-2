Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro formats the active Excel sheet by adjusting column widths, applying a header style, and adding borders.
    '

    ' Auto-fit all columns
    Cells.EntireColumn.AutoFit

    ' Format the header row (Row 1)
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200) ' Light grey background
        .HorizontalAlignment = xlCenter
    End With

    ' Add borders to the used range
    With ActiveSheet.UsedRange
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With

    ' Example: Format the first column as Date if it contains dates (optional, commented out)
    ' Columns(1).NumberFormat = "mm/dd/yyyy"

End Sub