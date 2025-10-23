defmodule CompileInfoMacro do
  defmacro print_and_save_compile_info do
    # Get compile-time information
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    
    # Generate a random filename
    random_name = 
      :crypto.strong_rand_bytes(10) 
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")
    
    # Compile-time information to save
    compile_info = %{
      module: module,
      file: file,
      line: line,
      timestamp: DateTime.utc_now(),
      random_file_name: random_name
    }
    
    # Print the information at compile time
    IO.puts("Compile-time information:")
    IO.puts("Module: #{inspect(compile_info.module)}")
    IO.puts("File: #{inspect(compile_info.file)}")
    IO.puts("Line: #{compile_info.line}")
    IO.puts("Timestamp: #{compile_info.timestamp}")
    IO.puts("Random file name: #{compile_info.random_file_name}")
    
    # Save the information to the randomly named file
    file_content = 
      "# Compile-time information\n" <>
      "# Generated at: #{compile_info.timestamp}\n" <>
      "compile_info = #{inspect(compile_info)}\n"
    
    File.write(random_name, file_content)
    IO.puts("Saved compile-time information to #{random_name}")
    
    # Return nil since this is a macro that's executed at compile time
    quote do
      nil
    end
  end
end

# Example usage of the macro
defmodule ExampleModule do
  require CompileInfoMacro
  
  # This will trigger the macro at compile time
  CompileInfoMacro.print_and_save_compile_info()
  
  def example_function do
    :ok
  end
end