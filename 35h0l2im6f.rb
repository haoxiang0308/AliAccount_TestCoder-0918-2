#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts '遍历数组并打印每个元素：'
array.each do |element|
  puts element
end

puts "\n使用另一种语法遍历数组："
# 也可以使用花括号语法
array.each { |item| puts "元素: \#{item}" }

# 使用索引遍历
puts "\n使用索引遍历数组："
array.each_with_index do |element, index|
  puts "索引 \#{index}: \#{element}"
end
