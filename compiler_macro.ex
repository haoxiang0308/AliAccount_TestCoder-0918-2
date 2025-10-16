defmodule CompilerInfo do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info do
    # 获取当前时间戳作为随机元素
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(999999)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时信息
    compile_info = %{
      module: __MODULE__,
      file: __CALLER__.file,
      line: __CALLER__.line,
      function: __CALLER__.function,
      timestamp: timestamp,
      random_suffix: random_suffix
    }

    # 打印编译时信息
    IO.puts("编译时信息:")
    IO.inspect(compile_info)

    # 将信息保存到随机命名的文件中
    file_content = """
    # 编译时信息
    # 生成时间: #{DateTime.to_string(DateTime.from_unix!(timestamp))}
    
    %{
      module: #{inspect(compile_info.module)},
      file: #{inspect(compile_info.file)},
      line: #{inspect(compile_info.line)},
      function: #{inspect(compile_info.function)},
      timestamp: #{inspect(compile_info.timestamp)},
      random_suffix: #{inspect(compile_info.random_suffix)}
    }
    """

    File.write(filename, file_content)
    IO.puts("编译时信息已保存到文件: #{filename}")

    # 返回一个简单的值，因为宏需要返回有效的Elixir语法
    quote do
      unquote(Macro.to_string(compile_info))
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompilerInfo

  def test_function do
    CompilerInfo.print_compile_info()
    "编译完成"
  end
end