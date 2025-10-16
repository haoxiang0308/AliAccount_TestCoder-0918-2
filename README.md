# Elixir 编译时信息宏

这个项目定义了一个 Elixir 宏，用于打印编译时信息并将其保存到随机命名的 `.ex` 文件中。

## 宏定义

`CompilerInfoMacro.print_compile_time_info/0` 宏收集以下编译时信息：

- 当前文件路径
- 当前行号
- 当前模块
- 当前函数
- 当前节点
- 编译时间
- Elixir 版本
- OTP 版本

## 使用方法

1. 引入宏定义：
   ```elixir
   Code.require_file("compiler_info_macro.ex")
   ```

2. 在模块中导入宏：
   ```elixir
   defmodule MyModule do
     import CompilerInfoMacro
   
     def my_function do
       print_compile_time_info()
       # 你的代码
     end
   end
   ```

3. 每次调用宏时，它会：
   - 打印编译时信息到控制台
   - 将相同信息保存到随机命名的 `.ex` 文件（格式为 `compile_info_{timestamp}_{random}.ex`）

## 示例

参见 `example_usage.exs` 文件，它演示了如何在不同模块和函数中使用该宏。

## 实现细节

宏使用 `__CALLER__` 特殊形式获取编译时上下文信息，并使用时间戳和随机数生成唯一的文件名，以避免文件冲突。