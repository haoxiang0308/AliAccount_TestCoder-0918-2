defmodule CompilerInfoMacro do
  @moduledoc """
  A module that defines a macro to print compile-time information 
  and save it to a randomly named .ex file.
  """

  defmacro print_compile_info() do
    # 获取当前时间戳
    timestamp = System.system_time(:second)
    # 生成随机数以确保文件名唯一
    random_suffix = :rand.uniform(1000000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 获取编译时信息
    compile_info = %{
      module: __CALLER__.module,
      file: __CALLER__.file,
      line: __CALLER__.line,
      elixir_version: System.version(),
      node: Node.self(),
      date: DateTime.utc_now() |> DateTime.to_string()
    }

    # 将信息转换为字符串
    info_string = 
      "Compile-time information:\n" <>
      "Module: #{inspect(compile_info.module)}\n" <>
      "File: #{inspect(compile_info.file)}\n" <>
      "Line: #{compile_info.line}\n" <>
      "Elixir version: #{compile_info.elixir_version}\n" <>
      "Node: #{inspect(compile_info.node)}\n" <>
      "Date: #{compile_info.date}\n"

    # 将信息写入随机命名的文件
    File.write(filename, info_string)
    
    # 打印信息到控制台
    IO.puts(info_string)

    quote do
      unquote(inspect(compile_info))
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompilerInfoMacro
  
  # 调用宏来打印编译时信息并保存到文件
  CompilerInfoMacro.print_compile_info()
end