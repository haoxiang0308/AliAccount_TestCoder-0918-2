# Elixir 编译时日志宏

这个项目包含一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 宏功能

`CompileTimeLogger.log_and_save/1` 宏具有以下功能：

1. 在编译时打印传入的消息
2. 生成一个随机命名的.ex文件
3. 将消息和时间戳保存到该文件中
4. 文件名格式为 `compile_log_{timestamp}_{random_suffix}.ex`

## 使用方法

```elixir
defmodule Example do
  require CompileTimeLogger

  # 使用宏在编译时记录信息
  CompileTimeLogger.log_and_save("这是编译时的一个示例消息")
  
  def hello do
    "Hello, World!"
  end
end
```

## 编译效果

当编译包含此宏的模块时，您将看到类似以下的输出：

```
编译时信息: "这是编译时的一个示例消息"
已将编译时信息保存到: /path/to/compile_log_1678886400_1234.ex
```

生成的文件将包含：

```elixir
# 编译时日志文件
# 生成时间: 2023-03-15T10:00:00Z
# 消息: 这是编译时的一个示例消息
```

## 注意事项

- 此宏仅在编译时执行，不会影响运行时性能
- 每次编译都可能生成不同的随机文件名
- 生成的文件会保存在当前工作目录中