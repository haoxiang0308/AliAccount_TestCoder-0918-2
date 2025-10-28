# 网络数据获取和保存工具

这个Dart程序包含一个异步函数，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 功能特点

- 异步获取网络数据
- 生成随机文件名以避免冲突
- 将获取的数据保存到.dart文件中
- 错误处理机制
- 可指定保存目录

## 文件说明

- `network_data_fetcher.dart`: 主程序文件，包含异步函数和示例用法
- `pubspec.yaml`: Dart包配置文件，定义了依赖项

## 使用方法

1. 确保已安装Dart SDK
2. 运行 `dart pub get` 安装依赖
3. 运行 `dart network_data_fetcher.dart` 执行示例

## 核心函数

`fetchAndSaveNetworkData(String url, {String? directory})`
- `url`: 要获取数据的网络地址
- `directory`: 可选参数，指定保存目录（默认为当前目录）
- 返回值: 保存文件的完整路径

## 实现细节

- 使用`http`包进行网络请求
- 使用`dart:io`包进行文件操作
- 使用`dart:math`包生成随机文件名
- 随机文件名格式为 `data_[随机字符]`，例如 `data_a1b2c3d4e5.dart`