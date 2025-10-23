import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 导入http包（需要在pubspec.yaml中添加依赖）
    // 这里使用HttpClient作为示例，您也可以使用http包
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    }
    
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    
    // 确定保存目录
    final saveDirectory = directory != null ? Directory(directory) : Directory.current;
    if (!await saveDirectory.exists()) {
      await saveDirectory.create(recursive: true);
    }
    
    // 创建文件路径
    final filePath = '${saveDirectory.path}${Platform.pathSeparator}$randomFileName';
    final file = File(filePath);
    
    // 写入数据到文件
    await file.writeAsString(responseBody);
    
    print('网络数据已保存到: $filePath');
    return filePath;
  } catch (e) {
    print('获取或保存网络数据时发生错误: $e');
    rethrow;
  }
}

/// 使用http包的替代实现（需要添加http依赖）
/// 要使用此版本，请在pubspec.yaml中添加: http: ^0.13.5
/*
Future<String> fetchAndSaveNetworkDataWithHttp(String url, {String? directory}) async {
  try {
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    }
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    
    // 确定保存目录
    final saveDirectory = directory != null ? Directory(directory) : Directory.current;
    if (!await saveDirectory.exists()) {
      await saveDirectory.create(recursive: true);
    }
    
    // 创建文件路径
    final filePath = '${saveDirectory.path}${Platform.pathSeparator}$randomFileName';
    final file = File(filePath);
    
    // 写入数据到文件
    await file.writeAsString(response.body);
    
    print('网络数据已保存到: $filePath');
    return filePath;
  } catch (e) {
    print('获取或保存网络数据时发生错误: $e');
    rethrow;
  }
}
*/

void main() async {
  // 示例使用
  try {
    // 从示例API获取数据并保存
    final filePath = await fetchAndSaveNetworkData(
      'https://jsonplaceholder.typicode.com/posts/1',
      directory: '/workspace'
    );
    print('成功保存文件: $filePath');
  } catch (e) {
    print('执行失败: $e');
  }
}