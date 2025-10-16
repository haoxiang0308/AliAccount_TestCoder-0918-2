# 引入宏定义
defmodule TestModule do
  require CompileInfoMacro

  def test_function do
    # 使用宏打印编译时信息
    compile_info = CompileInfoMacro.print_compile_info()
    IO.puts("Macro returned: #{inspect(compile_info)}")
    compile_info
  end

  defmacro test_macro_usage do
    CompileInfoMacro.print_compile_info()
  end
end

# 直接在模块顶层使用宏
CompileInfoMacro.print_compile_info()