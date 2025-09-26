#!/usr/bin/env ruby

# An example of using a block to iterate over an array in Ruby
# This script defines an array and prints each element using the `each` method.

# Define an array of fruits
fruits = ["apple", "banana", "cherry", "date"]

# Use the `each` method with a block to print each element
puts "Iterating over the array using a block:"
fruits.each do |fruit|
  puts fruit
end

puts "\nUsing a block with the `map` method to transform elements:"
# Use the `map` method with a block to transform each element
capitalized_fruits = fruits.map do |fruit|
  fruit.capitalize
end

puts capitalized_fruits