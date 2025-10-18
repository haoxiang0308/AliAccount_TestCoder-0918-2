import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// 注意：使用Dart的内置HttpClient实现
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    HttpClient client = HttpClient();
    Uri uri = Uri.parse(url);
    
    // 发起HTTP GET请求
    HttpClientRequest request = await client.getUrl(uri);
    HttpClientResponse response = await request.close();
    
    // 检查响应状态
    if (response.statusCode != 200) {
      client.close();
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '/workspace/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  StringBuffer stringBuffer = StringBuffer();
  
  for (int i = 0; i < 10; i++) {
    stringBuffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return stringBuffer.toString();
}

void main() async {
  // 示例：获取JSONPlaceholder的API数据
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('文件保存成功: $savedFilePath');
  } catch (e) {
    print('程序执行失败: $e');
  }
}