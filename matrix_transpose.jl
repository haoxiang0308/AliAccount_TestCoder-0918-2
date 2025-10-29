# 创建一个矩阵并进行转置操作

# 定义一个3x3的矩阵
matrix = [1 2 3;
          4 5 6;
          7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 创建一个随机命名的文件来保存结果（这里使用固定名称作为示例）
println("\n程序执行完成")