# 创建一个 3x3 的矩阵
A = [1 2 3; 4 5 6; 7 8 9]
println("原始矩阵 A:")
display(A)

# 对矩阵 A 进行转置操作
A_transposed = transpose(A)
# 或者使用 A' 也可以实现转置
# A_transposed = A'

println("\n转置后的矩阵 A':")
display(A_transposed)

# 将结果保存到一个随机命名的 .jl 文件中
# 注意：Julia 中没有直接的随机文件名生成函数，我们手动创建一个
output_filename = "matrix_result_" * string(floor(Int, time() * 1000)) * ".jl"

# 将矩阵和其转置写入文件
open(output_filename, "w") do io
    println(io, "# 该文件由 Julia 脚本自动生成")
    println(io, "# 原始矩阵 A:")
    println(io, "A = ", A)
    println(io, "# 转置后的矩阵 A':")
    println(io, "A_transposed = ", A_transposed)
end

println("\n结果已保存到文件: ", output_filename)
