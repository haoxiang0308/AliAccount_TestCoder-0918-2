defmodule CompileInfoMacro do
  defmacro print_and_save_compile_info do
    # Get compile-time information
    file = __CALLER__.file
    line = __CALLER__.line
    module = __CALLER__.module
    function = elem(__CALLER__.function || {:unknown, 0}, 0)
    
    # Create compile-time information map
    compile_info = %{
      file: file,
      line: line,
      module: module,
      function: function,
      timestamp: DateTime.utc_now(),
      node: Node.self()
    }
    
    # Print compile-time information
    IO.puts("Compile-time information:")
    IO.puts("File: #{inspect(compile_info.file)}")
    IO.puts("Line: #{compile_info.line}")
    IO.puts("Module: #{inspect(compile_info.module)}")
    IO.puts("Function: #{inspect(compile_info.function)}")
    IO.puts("Timestamp: #{compile_info.timestamp}")
    IO.puts("Node: #{inspect(compile_info.node)}")
    
    # Generate a random filename
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    filename = "compile_info_#{random_suffix}.ex"
    
    # Prepare content to save
    content = """
    # Compile-time Information
    # Generated at: #{compile_info.timestamp}
    
    %{
      file: #{inspect(compile_info.file)},
      line: #{compile_info.line},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      timestamp: #{inspect(compile_info.timestamp)},
      node: #{inspect(compile_info.node)}
    }
    """
    
    # Write the compile-time information to the randomly named file
    File.write!(filename, content)
    IO.puts("Compile-time information saved to: #{filename}")
    
    # Return the compile-time information
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# Example usage
defmodule TestModule do
  import CompileInfoMacro
  
  def test_function do
    compile_info = print_and_save_compile_info()
    IO.inspect(compile_info, label: "Compile Info in Runtime")
    :ok
  end
end