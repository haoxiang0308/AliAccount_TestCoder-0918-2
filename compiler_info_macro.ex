defmodule CompilerInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info do
    # 获取当前时间戳作为随机文件名的一部分
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "/workspace/compile_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时信息
    compile_info = %{
      file: __CALLER__.file,
      module: __CALLER__.module,
      function: __CALLER__.function,
      line: __CALLER__.line,
      timestamp: DateTime.utc_now()
    }

    # 打印编译时信息
    IO.puts("编译时信息:")
    IO.puts("  文件: #{inspect(compile_info.file)}")
    IO.puts("  模块: #{inspect(compile_info.module)}")
    IO.puts("  函数: #{inspect(compile_info.function)}")
    IO.puts("  行号: #{inspect(compile_info.line)}")
    IO.puts("  时间戳: #{inspect(compile_info.timestamp)}")

    # 将信息保存到随机命名的文件中
    File.write!(filename, """
    # 编译时信息 - #{DateTime.to_string(compile_info.timestamp)}
    # 文件: #{inspect(compile_info.file)}
    # 模块: #{inspect(compile_info.module)}
    # 函数: #{inspect(compile_info.function)}
    # 行号: #{inspect(compile_info.line)}

    %{
      file: #{inspect(compile_info.file)},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      line: #{inspect(compile_info.line)},
      timestamp: #{inspect(compile_info.timestamp)}
    }
    """)

    IO.puts("编译时信息已保存到: #{filename}")

    # 宏返回的代码（这里什么都不做，只用于副作用）
    quote do
      :ok
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompilerInfoMacro

  def test_function do
    CompilerInfoMacro.print_compile_time_info()
    "测试函数执行完成"
  end
end