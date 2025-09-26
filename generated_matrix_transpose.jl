# 生成的Julia代码用于创建矩阵并进行转置
matrix = [1 2 3; 4 5 6]
println("原始矩阵:")
println(matrix)

transposed_matrix = transpose(matrix)
println("转置后的矩阵:")
println(transposed_matrix)

# 也可以使用 ' 来进行转置 (apostrophe operator)
transposed_matrix2 = matrix'
println("使用 ' 运算符转置后的矩阵:")
println(transposed_matrix2)
