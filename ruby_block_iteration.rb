#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Using each block to iterate through array elements:"
array.each do |element|
  puts element
end

puts "\nUsing each block with a different syntax:"
array.each { |element| puts "Element: #{element}" }

puts "\nUsing map block to transform and print elements:"
doubled = array.select { |element| element.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numeric elements: #{doubled}"

puts "\nUsing collect block (same as map):"
squared = array.select { |element| element.is_a?(Numeric) }.collect { |num| num ** 2 }
puts "Squared numeric elements: #{squared}"