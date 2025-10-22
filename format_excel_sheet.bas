Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255)    ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns if any (assuming date columns might be in common positions)
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsDate(cell.Value) And cell.Value <> "" Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Format the first column as an example
    ws.Columns(1).HorizontalAlignment = xlLeft
    
    MsgBox "Worksheet formatting completed!", vbInformation
End Sub