# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时收集和保存信息。

## 功能

- 在编译时收集以下信息：
  - 文件名
  - 模块名
  - 函数名和参数数量
  - 行号
  - 节点信息
  - Elixir版本
  - 编译时间

- 将收集到的信息打印到控制台
- 将信息保存到随机命名的.ex文件中（使用时间戳和随机数生成唯一文件名）

## 文件说明

- `compiler_macro.ex`：定义了`CompilerInfo`模块和`print_and_save_compile_info/0`宏
- `test_macro.exs`：基本测试脚本
- `complete_example.exs`：完整示例，展示宏在不同场景下的使用
- `compile_info_*.ex`：生成的包含编译时信息的文件（文件名会包含时间戳和随机数）

## 使用方法

```elixir
defmodule Example do
  require CompilerInfo

  def example_function do
    CompilerInfo.print_and_save_compile_info()
  end
end
```

## 特点

- 使用`__CALLER__`宏获取编译时上下文信息
- 使用时间戳和随机数确保生成的文件名唯一
- 在编译时执行，因此信息反映实际编译环境
- 生成的文件格式清晰，易于阅读和解析