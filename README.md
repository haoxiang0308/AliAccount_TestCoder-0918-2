# Elixir Compile-Time Information Macro

This project demonstrates an Elixir macro that captures and saves compile-time information to a randomly named file.

## What the macro does

The `print_and_save_compile_info/0` macro:

1. Captures compile-time information including:
   - Module name
   - File name
   - Line number
   - Timestamp
   - Randomly generated filename

2. Prints the information to the console at compile time

3. Saves the information to a randomly named `.ex` file using `:crypto.strong_rand_bytes/1` to generate the random name

## Files

- `elixir_macro.ex` - Contains the macro definition and example usage
- `[random].ex` - A randomly named file created during compilation containing the compile-time information

## How it works

The macro uses Elixir's `__CALLER__` to access compile-time information about the calling context. It generates a random filename using cryptographic random bytes, saves the compile-time data to that file, and prints the information to the console.

## Example Output

When compiling `macro_example.ex`, you'll see output similar to:

```
Compile-time information:
Module: ExampleModule
File: "/workspace/macro_example.ex"
Line: 52
Timestamp: 2025-10-23 12:45:18.863318Z
Random file name: f3e3e6a7f483289f1605.ex
Saved compile-time information to f3e3e6a7f483289f1605.ex
```

And a file with a random name will be created containing the same information in Elixir format.