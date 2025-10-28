# 创建矩阵并进行转置操作
println("创建一个3x3的矩阵:")

# 创建一个3x3的矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]
println(matrix)

println("\n对矩阵进行转置操作:")
transposed_matrix = transpose(matrix)
println(transposed_matrix)

println("\n使用 ' operator 进行转置:")
transposed_matrix_alt = matrix'
println(transposed_matrix_alt)

# 创建一个随机矩阵并转置
println("\n创建一个随机4x3矩阵:")
random_matrix = rand(4, 3)
println(random_matrix)

println("\n对随机矩阵进行转置:")
random_transposed = random_matrix'
println(random_transposed)

println("\n矩阵维度:")
println("原矩阵维度: ", size(random_matrix))
println("转置后矩阵维度: ", size(random_transposed))