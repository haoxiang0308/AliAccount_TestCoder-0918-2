Sub FormatSheet()
    '
    ' FormatSheet Macro
    ' Formats the active Excel sheet by setting headers, auto-fitting columns, and adding borders.
    '

    ' Set headers in row 1 if empty
    If Range("A1").Value = "" Then
        Range("A1").Value = "Name"
        Range("B1").Value = "Age"
        Range("C1").Value = "City"
    End If

    ' Format header row
    With Range("A1:C1")
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200) ' Light grey background
    End With

    ' Auto-fit columns
    Columns("A:C").AutoFit

    ' Add borders to the used range
    Dim ws As Worksheet
    Set ws = ActiveSheet
    Dim rng As Range
    Set rng = ws.UsedRange
    With rng.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With

    MsgBox "Sheet formatting complete!"
End Sub