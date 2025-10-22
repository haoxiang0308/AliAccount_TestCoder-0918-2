# Matrix creation and transpose example

# Original matrix:
matrix = 3×3 Matrix{Int64}:
 1  2  3
 4  5  6
 7  8  9

# Transposed matrix:
transposed_matrix = 3×3 transpose(::Matrix{Int64}) with eltype Int64:
 1  4  7
 2  5  8
 3  6  9

println("Original matrix:")
display(matrix)
println()

println("Transposed matrix:")
display(transposed_matrix)
