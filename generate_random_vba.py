import random
import string
import os

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.vba"

def create_vba_macro_content():
    """Return the VBA macro content"""
    return """' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column as date if possible
    On Error Resume Next
    ws.Columns(1).NumberFormat = "mm/dd/yyyy"
    On Error GoTo 0
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternate rows with light gray background
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    MsgBox "Excel sheet formatting completed successfully!"
End Sub"""

def main():
    # Generate random filename
    random_filename = generate_random_vba_filename()
    full_path = f"/workspace/{random_filename}"
    
    # Write the VBA content to the file
    with open(full_path, 'w') as file:
        file.write(create_vba_macro_content())
    
    print(f"VBA macro saved to: {full_path}")
    return full_path

if __name__ == "__main__":
    main()