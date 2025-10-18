# Dart 网络数据获取器

这个项目包含一个Dart异步函数，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 文件说明

- `network_data_fetcher.dart` - 主要的Dart源代码文件，包含异步网络请求和文件保存功能
- `pubspec.yaml` - Dart项目配置文件，定义了项目依赖

## 功能说明

`network_data_fetcher.dart` 文件包含以下功能：

1. `fetchAndSaveData(String url)` - 异步函数，从指定URL获取数据并保存到随机命名的.dart文件中
2. `generateRandomFileName()` - 生成随机文件名的辅助函数
3. `main()` - 示例使用函数

## 如何运行

要运行此代码，您需要：

1. 安装Dart SDK (版本 >= 2.17.0)
2. 在项目目录中运行 `dart pub get` 安装依赖
3. 运行代码：`dart network_data_fetcher.dart`

## 代码特点

- 使用 `http` 包进行网络请求
- 使用 `dart:io` 和 `dart:math` 库处理文件和随机数生成
- 错误处理机制
- 异步编程模式
- 随机文件命名功能