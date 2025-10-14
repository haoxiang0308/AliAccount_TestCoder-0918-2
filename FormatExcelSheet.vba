Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro formats the active Excel sheet with a title, headers, and basic styling.
    '

    ' Disable screen updating for faster macro execution
    Application.ScreenUpdating = False

    ' Clear any existing formatting on the used range
    Cells.ClearFormats

    ' --- Formatting the Header Row (Row 1) ---
    With Rows(1)
        .Font.Bold = True
        .Font.Size = 12
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255)   ' White font
        .HorizontalAlignment = xlCenter
    End With

    ' --- Formatting the Title Row (Row 1) ---
    ' Assumes the title is in cell A1
    With Range("A1")
        .Value = "Formatted Report" ' Example title
        .Font.Size = 16
        .Font.Bold = True
        .Interior.Color = RGB(155, 187, 89) ' Green background for title
        .Font.Color = RGB(0, 0, 0)         ' Black font
        .HorizontalAlignment = xlCenter
        ' Merge cells A1 to E1 for a wider title
        .Resize(1, 5).Merge
    End With

    ' --- Formatting the Data Rows (starting from Row 2) ---
    ' Example: Format columns A to E
    Dim dataRange As Range
    Set dataRange = Range("A2:E100") ' Adjust range as needed

    With dataRange
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
        .VerticalAlignment = xlTop
    End With

    ' Format column headers (A1 to E1 after merge)
    With Range("A1:E1")
        .Font.Bold = True
        .Font.Size = 12
        .Interior.Color = RGB(79, 129, 189)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With

    ' --- Formatting specific columns ---
    ' Example: Format column B (Date) if needed
    ' Columns("B:B").NumberFormat = "dd/mm/yyyy"

    ' Example: Format column E (Currency) if needed
    ' Columns("E:E").NumberFormat = "$#,##0.00"

    ' Re-enable screen updating
    Application.ScreenUpdating = True

    MsgBox "Excel sheet formatting complete!", vbInformation, "Macro Complete"

End Sub
