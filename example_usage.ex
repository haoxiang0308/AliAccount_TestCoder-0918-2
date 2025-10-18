defmodule Example do
  require CompileTimeLogger

  # 使用宏在编译时记录信息
  CompileTimeLogger.log_and_save("这是编译时的一个示例消息")
  
  def hello do
    "Hello, World!"
  end
end