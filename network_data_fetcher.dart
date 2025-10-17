import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveData(String url) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 创建带请求头的请求
    final request = http.Request('GET', Uri.parse(url));
    request.headers['User-Agent'] = 'Dart Network Fetcher';
    request.headers['Accept'] = 'application/json';
    
    // 发送HTTP GET请求
    final response = await http.Client().send(request);
    final responseBody = await response.stream.bytesToString();
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '/workspace/$randomFileName';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(responseBody);
      
      print('数据已成功保存到 $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成10个字符的随机字符串
  String randomString = String.fromCharCodes(
    Iterable.generate(10, (_) => chars.codeUnitAt(random.nextInt(chars.length))),
  );
  
  return '${randomString}.dart';
}

/// 主函数示例
void main() async {
  // 示例URL - 使用JSONPlaceholder API
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String savedFilePath = await fetchAndSaveData(url);
    print('文件保存路径: $savedFilePath');
  } catch (e) {
    print('程序执行失败: $e');
  }
}