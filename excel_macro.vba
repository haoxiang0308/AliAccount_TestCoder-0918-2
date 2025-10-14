Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro formats the active Excel sheet by adding headers, bolding the first row,
    ' auto-fitting columns, and adding borders.
    '

    ' Disable screen updating for better performance
    Application.ScreenUpdating = False

    ' Ensure we are on the active sheet
    With ActiveSheet
        ' Add sample headers in the first row if they don't exist
        If .Cells(1, 1).Value = "" Then
            .Cells(1, 1).Value = "Name"
            .Cells(1, 2).Value = "Age"
            .Cells(1, 3).Value = "City"
        End If

        ' Format the header row
        With .Rows(1)
            .Font.Bold = True
            .Interior.Color = RGB(200, 200, 200) ' Light grey background
        End With

        ' Auto-fit all columns based on content
        .Columns.AutoFit

        ' Add borders to the used range
        .UsedRange.Borders.LineStyle = xlContinuous

    End With

    ' Re-enable screen updating
    Application.ScreenUpdating = True

    MsgBox "Excel sheet formatted successfully!", vbInformation

End Sub