# An example Ruby script to traverse an array using a block and print each element.

# Define an array of elements
fruits = ['apple', 'banana', 'cherry', 'date']

# Use the .each method with a block to iterate over the array
fruits.each do |fruit|
  puts fruit
end

puts "Traversal complete."