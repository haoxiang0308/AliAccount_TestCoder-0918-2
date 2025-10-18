# Generate a random filename
using Random
random_name = "matrix_" * string(rand(UInt32), base=36) * ".jl"

# Content for the Julia file
julia_content = """
# Create a sample matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println(\"Original matrix:\")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)

println(\"Transposed matrix:\")
display(transposed_matrix)
println()

# Another way to transpose in Julia
transposed_matrix_alt = matrix'
println(\"Transposed matrix using ' operator:\")
display(transposed_matrix_alt)
"""

# Write the content to the randomly named file
write(random_name, julia_content)

println("Created file: ", random_name)