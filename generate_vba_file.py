import random
import string
import os

def generate_random_filename(ext=".vba"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(10))
    return f"macro_{random_part}{ext}"

def create_vba_file():
    # VBA macro content
    vba_content = '''Sub FormatExcelSheet()
    ' Format headers
    With Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(55, 96, 146)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Format the data range with borders
    Dim lastRow As Long
    Dim lastCol As Long
    lastRow = Cells(Rows.Count, 1).End(xlUp).Row
    lastCol = Cells(1, Columns.Count).End(xlToLeft).Column
    With Range(Cells(1, 1), Cells(lastRow, lastCol))
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format alternate rows
    Dim i As Long
    For i = 2 To lastRow Step 2
        Rows(i).Interior.Color = RGB(242, 242, 242)
    Next i
    
    MsgBox "Formatting completed successfully!"
End Sub'''

    # Generate random filename
    filename = generate_random_filename()
    
    # Write the VBA content to the file
    with open(filename, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {filename}")
    return filename

if __name__ == "__main__":
    create_vba_file()