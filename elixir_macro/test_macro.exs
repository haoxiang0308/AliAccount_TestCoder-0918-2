# Load the macro module
Code.compile_file("macro_with_compile_info.ex")

# Use the macro in a test module
defmodule TestModule do
  import CompileInfoMacro
  
  def test_function do
    compile_info = print_and_save_compile_info()
    IO.inspect(compile_info, label: "Compile Info in Runtime")
    :ok
  end
end

# Call the function to trigger the macro
TestModule.test_function()