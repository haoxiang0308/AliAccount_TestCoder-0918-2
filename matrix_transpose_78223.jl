# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)
# 或者可以使用 matrix'

println("转置后的矩阵:")
println(transposed_matrix)

# 创建一个非方阵进行演示
matrix2 = [1 2 3 4; 5 6 7 8]

println("\\n第二个矩阵 (2x4):")
println(matrix2)

println("第二个矩阵的转置 (4x2):")
println(transpose(matrix2))
