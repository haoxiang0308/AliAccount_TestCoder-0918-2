defmodule CompileTimeMacro do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_and_save_compile_info(module_name) do
    # 获取当前时间戳作为随机元素
    timestamp = System.system_time(:second)
    # 生成随机数
    random_num = :rand.uniform(1000000)
    filename = "compile_info_#{timestamp}_#{random_num}.ex"
    
    # 编译时信息
    compile_info = %{
      module: unquote(module_name),
      file: __CALLER__.file,
      line: __CALLER__.line,
      timestamp: timestamp,
      random_identifier: random_num
    }
    
    # 打印编译时信息
    IO.puts("编译时信息:")
    IO.inspect(compile_info)
    
    # 将信息保存到随机命名的文件中
    file_content = """
    # 编译时信息 - #{filename}
    # 模块: #{inspect(compile_info.module)}
    # 文件: #{compile_info.file}
    # 行号: #{compile_info.line}
    # 时间戳: #{compile_info.timestamp}
    # 随机标识符: #{compile_info.random_identifier}
    
    defmodule CompileInfo do
      def get_info do
        unquote(Macro.escape(compile_info))
      end
    end
    """
    
    File.write(filename, file_content)
    IO.puts("编译时信息已保存到文件: #{filename}")
    
    quote do
      unquote(module_name)
    end
  end
  
  # 辅助宏，只用于打印信息
  defmacro print_compile_info do
    compile_info = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      function: __CALLER__.function,
      module: __CALLER__.module
    }
    
    IO.puts("编译时信息 - 位置详情:")
    IO.inspect(compile_info)
    
    quote do
      unquote(compile_info)
    end
  end
end

# 使用示例
defmodule ExampleModule do
  require CompileTimeMacro
  
  # 使用宏来打印和保存编译时信息
  CompileTimeMacro.print_and_save_compile_info(__MODULE__)
  
  def hello do
    "Hello from #{__MODULE__}"
  end
  
  def test_compile_info do
    CompileTimeMacro.print_compile_info()
  end
end