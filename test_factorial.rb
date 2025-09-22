require_relative 'factorial_method'

# Test cases
puts "Testing factorial method:"
puts "factorial(0) = #{factorial(0)} (expected 1)"
puts "factorial(1) = #{factorial(1)} (expected 1)"
puts "factorial(5) = #{factorial(5)} (expected 120)"
puts "factorial(10) = #{factorial(10)} (expected 3628800)"

begin
  factorial(-1)
rescue ArgumentError => e
  puts "factorial(-1) correctly raised an error: #{e.message}"
end