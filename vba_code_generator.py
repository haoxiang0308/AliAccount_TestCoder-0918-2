import random
import string
import os

def generate_vba_code():
    """生成使用循环填充Excel单元格的VBA代码"""
    vba_code = '''Sub FillCellsUsingLoop()
    Dim i As Integer
    Dim j As Integer
    
    ' 填充A列到E列，第1行到第10行
    For i = 1 To 10
        For j = 1 To 5
            Cells(i, j).Value = "Row " & i & " Col " & j
        Next j
    Next i
    
    MsgBox "Cells filled successfully using loops!"
End Sub

Sub FillCellsWithNumbers()
    Dim i As Integer
    
    ' 在A列填充1到20的数字
    For i = 1 To 20
        Cells(i, 1).Value = i
    Next i
End Sub

Sub FillCellsInRectangle()
    Dim row As Integer
    Dim col As Integer
    
    ' 填充矩形区域：B2到F6
    For row = 2 To 6
        For col = 2 To 6
            Cells(row, col).Value = "R" & row & "C" & col
        Next col
    Next row
End Sub
'''
    return vba_code

def generate_random_filename(extension=".vba"):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"random_{random_string}{extension}"

def main():
    # 生成VBA代码
    vba_code = generate_vba_code()
    
    # 生成随机文件名
    filename = generate_random_filename(".vba")
    
    # 保存到文件
    filepath = os.path.join("/workspace", filename)
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(vba_code)
    
    print(f"VBA代码已保存到: {filepath}")
    print("\n生成的VBA代码内容：")
    print(vba_code)

if __name__ == "__main__":
    main()