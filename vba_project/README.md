# VBA Function for Calculating Sum of Cells

This project contains a VBA module with a function to calculate the sum of cells in Excel.

## Files

- `SumModule.bas` - VBA module containing the SumCells function and a test subroutine

## How to Use

1. Open Microsoft Excel
2. Press `Alt + F11` to open the VBA editor
3. In the VBA editor, go to `File` > `Import File`
4. Select the `SumModule.bas` file
5. Close the VBA editor and return to Excel
6. You can now use the `SumCells` function in your worksheets:
   - Select a range of cells
   - Use the function like: `=SumCells(A1:A10)`
7. You can also run the `TestSumCells` subroutine:
   - Select a range of cells
   - Press `Alt + F8`, select `TestSumCells`, and click `Run`

## Function Details

### SumCells(rng As Range) As Double
Calculates the sum of all numeric values in the specified range.

Parameters:
- rng: The range of cells to sum

Returns:
- The sum of numeric values in the range

### TestSumCells()
A test subroutine that calculates the sum of the currently selected cells and displays the result in a message box.