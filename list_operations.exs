#!/usr/bin/env elixir

# Create a list
original_list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

# Filter the list to get only even numbers
filtered_list = Enum.filter(original_list, fn x -> rem(x, 2) == 0 end)

# Map the filtered list to square each number
mapped_list = Enum.map(filtered_list, fn x -> x * x end)

# Generate a random filename
random_filename = "result_#{:rand.uniform(100000)}.txt"

# Create the content to save
content = """
Original List: #{inspect(original_list)}
Filtered List (even numbers only): #{inspect(filtered_list)}
Mapped List (squares of even numbers): #{inspect(mapped_list)}
"""

# Write the content to the file with the random name
File.write!(random_filename, content)

IO.puts("Operations completed!")
IO.puts("Original list: #{inspect(original_list)}")
IO.puts("Filtered list (even numbers): #{inspect(filtered_list)}")
IO.puts("Mapped list (squares of even numbers): #{inspect(mapped_list)}")
IO.puts("Results saved to: #{random_filename}")