Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255)    ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim i As Integer
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format date columns if any (assuming dates might be in columns with "date" in the header)
    Dim col As Integer
    For col = 1 To ws.UsedRange.Columns.Count
        If InStr(LCase(ws.Cells(1, col).Value), "date") > 0 Then
            ws.Columns(col).NumberFormat = "mm/dd/yyyy"
        End If
    Next col
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub