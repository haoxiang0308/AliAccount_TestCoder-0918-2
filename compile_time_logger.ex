defmodule CompileTimeLogger do
  @moduledoc """
  一个用于在编译时打印信息并保存到随机命名文件的宏模块
  """

  defmacro log_and_save(message) do
    # 生成随机文件名
    random_name = generate_random_filename()
    file_path = Path.join(File.cwd!(), random_name)

    # 在编译时打印信息
    IO.puts("编译时信息: #{inspect(message)}")
    
    # 准备要保存的内容
    content = """
    # 编译时日志文件
    # 生成时间: #{DateTime.to_string(DateTime.utc_now())}
    # 消息: #{message}
    """
    
    # 将信息写入随机命名的.ex文件
    File.write!(file_path, content)
    IO.puts("已将编译时信息保存到: #{file_path}")
    
    # 返回消息，以便在代码中使用
    quote do
      unquote(message)
    end
  end

  defp generate_random_filename do
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    "compile_log_#{timestamp}_#{random_suffix}.ex"
  end
end