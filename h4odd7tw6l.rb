#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Using each block to iterate through the array and print elements
puts "Using 'each' block to iterate:"
array.each do |element|
  puts element
end

puts "\nUsing 'each' block with a different approach:"
array.each { |element| puts "Element: #{element}" }

# Additional example with index using each_with_index
puts "\nUsing 'each_with_index' block:"
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end