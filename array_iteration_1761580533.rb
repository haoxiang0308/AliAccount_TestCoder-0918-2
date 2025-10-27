#!/usr/bin/env ruby

# Define an array of elements
array = ["apple", "banana", "cherry", "date", "elderberry"]

puts "Using each block to iterate through array and print elements:"
array.each do |element|
  puts element
end

puts "\nUsing each_with_index block:"
array.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

puts "\nUsing a block with select to filter elements and then print:"
selected = array.select { |element| element.length > 5 }
puts "Elements with length greater than 5:"
selected.each { |element| puts element }

puts "\nUsing map block to transform and print:"
capitalized = array.map { |element| element.capitalize }
puts "Capitalized elements:"
capitalized.each { |element| puts element }