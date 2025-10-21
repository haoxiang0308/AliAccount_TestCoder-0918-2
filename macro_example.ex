defmodule CompileTimeInfo do
  defmacro print_and_save_compile_info do
    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_string()
    
    # 获取当前模块和函数信息
    env = __CALLER__
    module = env.module
    file = env.file
    line = env.line

    # 创建编译时信息
    compile_info = %{
      module: module,
      file: file,
      line: line,
      timestamp: timestamp,
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }

    # 打印编译时信息到控制台
    IO.puts("=== 编译时信息 ===")
    IO.puts("模块: #{inspect(compile_info.module)}")
    IO.puts("文件: #{compile_info.file}")
    IO.puts("行号: #{compile_info.line}")
    IO.puts("时间戳: #{compile_info.timestamp}")
    IO.puts("节点: #{compile_info.node}")
    IO.puts("Elixir版本: #{compile_info.elixir_version}")
    IO.puts("OTP版本: #{compile_info.otp_version}")
    IO.puts("=================")

    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    filename = "compile_info_#{random_suffix}.ex"

    # 将信息保存到随机命名的.ex文件中
    file_content = """
    # 编译时信息记录
    # 生成时间: #{compile_info.timestamp}
    
    %{
      module: #{inspect(compile_info.module)},
      file: "#{compile_info.file}",
      line: #{compile_info.line},
      timestamp: "#{compile_info.timestamp}",
      node: #{inspect(compile_info.node)},
      elixir_version: "#{compile_info.elixir_version}",
      otp_version: "#{compile_info.otp_version}"
    }
    """

    File.write(filename, file_content)
    IO.puts("编译时信息已保存到文件: #{filename}")

    # 返回一个简单的值，因为宏必须返回有效的Elixir语法
    quote do
      unquote("Compile info saved to file")
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompileTimeInfo
  
  # 使用宏
  CompileTimeInfo.print_and_save_compile_info()
  
  def test_function do
    "This is a test function"
  end
end