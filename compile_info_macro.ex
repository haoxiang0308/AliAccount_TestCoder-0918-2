defmodule CompileInfoMacro do
  @moduledoc """
  A module that provides a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_compile_info() do
    # 获取编译时信息
    file = __CALLER__.file
    module = __CALLER__.module
    function = __CALLER__.function
    line = __CALLER__.line

    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16() |> String.downcase()
    filename = "/workspace/#{random_name}.ex"

    # 编译时信息
    info = %{
      file: file,
      module: module,
      function: function,
      line: line,
      timestamp: DateTime.utc_now()
    }

    # 打印信息
    IO.puts("Compile-time information:")
    IO.puts("File: #{inspect(info.file)}")
    IO.puts("Module: #{inspect(info.module)}")
    IO.puts("Function: #{inspect(info.function)}")
    IO.puts("Line: #{inspect(info.line)}")
    IO.puts("Timestamp: #{inspect(info.timestamp)}")

    # 将信息保存到随机命名的文件
    File.write!(filename, """
    # Compile-time information generated at #{inspect(info.timestamp)}
    # File: #{inspect(info.file)}
    # Module: #{inspect(info.module)}
    # Function: #{inspect(info.function)}
    # Line: #{inspect(info.line)}

    compile_info = unquote(Macro.escape(info))
    """)

    IO.puts("Compile-time information saved to #{filename}")

    # 宏的返回值（可以是任何有效的Elixir表达式）
    quote do
      unquote(Macro.escape(info))
    end
  end
end