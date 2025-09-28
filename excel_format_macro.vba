Attribute VB_Name = "excel_format_macro"
Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro applies basic formatting to the active Excel sheet.
    '

    ' Set the font name and size for the entire sheet
    Cells.Font.Name = "Calibri"
    Cells.Font.Size = 11

    ' Auto-fit all columns
    Columns.AutoFit

    ' Format the header row (Row 1) if it exists
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(217, 225, 242) ' Light blue background
        .HorizontalAlignment = xlCenter
    End With

    ' Add borders to the used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With

    ' Format any numbers in the sheet
    Columns("A:Z").Select
    Selection.NumberFormat = "General"

    ' Deselect to clean up
    ActiveSheet.Cells(1, 1).Select

End Sub