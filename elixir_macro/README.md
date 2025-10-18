# Elixir Compile-Time Information Macro

This project contains an Elixir macro that captures and prints compile-time information, then saves it to a randomly named `.ex` file.

## Features

- Captures compile-time information including file, line, module, and function
- Prints the information at compile time
- Saves the information to a randomly named `.ex` file
- Returns the compile-time information for use at runtime

## Files

- `macro_with_compile_info.ex`: Contains the macro implementation
- `test_macro.exs`: Example usage of the macro
- `compile_info_*.ex`: Generated files with random names containing compile-time information

## How the Macro Works

The `print_and_save_compile_info` macro captures the following information at compile time:

- File: The source file where the macro is called
- Line: The line number where the macro is called
- Module: The module where the macro is called
- Function: The function where the macro is called
- Timestamp: The time when compilation occurred
- Node: The current node name

## Usage

To use this macro in your Elixir project:

1. Include the `CompileInfoMacro` module in your project
2. Import the macro in your module
3. Call `print_and_save_compile_info()` where you want to capture compile-time information

```elixir
defmodule MyModule do
  import CompileInfoMacro

  def my_function do
    compile_info = print_and_save_compile_info()
    # Use compile_info in your runtime code
    :ok
  end
end
```

## Example Output

When the macro is compiled, it will print information similar to:

```
Compile-time information:
File: "test_macro.exs"
Line: 6
Module: TestModule
Function: :test_function
Timestamp: ~U[2023-06-15 12:34:56.789123Z]
Node: :nonode@nohost
Compile-time information saved to: compile_info_a1b2c3d4e5f6.ex
```

## Random File Naming

The macro generates a random suffix using `:crypto.strong_rand_bytes(8)` and creates a file with the pattern `compile_info_[random_suffix].ex`. This ensures unique filenames for each compilation.

## Installation

To install Elixir, follow the instructions at [https://elixir-lang.org/install.html](https://elixir-lang.org/install.html).

## Running the Example

After installing Elixir, run the example with:

```bash
cd /workspace/elixir_macro
elixir test_macro.exs
```

This will compile and run the test script, demonstrating the macro in action.