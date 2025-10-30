Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers in row 1
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format the first column as text with grey background
    With ws.Columns(1)
        .Interior.Color = RGB(217, 217, 217) ' Light grey
        .Font.Bold = True
    End With
    
    ' Format numeric columns with borders
    Dim lastCol As Integer
    Dim lastRow As Integer
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    
    ' Apply borders to the used range
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol))
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format even rows with a light grey background for better readability
    Dim i As Integer
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Very light grey
        End If
    Next i
    
    ' Format date columns if any (assuming dates might be in certain columns)
    Dim col As Integer
    For col = 1 To lastCol
        If IsDate(ws.Cells(2, col).Value) Then
            ws.Columns(col).NumberFormat = "mm/dd/yyyy"
        End If
    Next col
    
    ' Add a title at the top of the sheet
    ws.Range("A1").Select
    ws.Range("A1").Value = "FORMATTED DATA REPORT"
    ws.Range("A1").Font.Size = 14
    ws.Range("A1").Font.Bold = True
    
    ' Merge and center the title across the top
    ws.Range("A1").Resize(1, lastCol).Merge
    ws.Range("A1").HorizontalAlignment = xlCenter
    
    MsgBox "Excel sheet formatting completed successfully!"
End Sub