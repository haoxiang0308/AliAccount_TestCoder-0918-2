import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveData(String url) async {
  try {
    // 使用http包获取网络数据
    http.Response response = await http.get(Uri.parse(url));
    
    // 检查响应是否成功
    if (response.statusCode == 200) {
      String data = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 将数据写入随机命名的.dart文件
      File file = File(randomFileName);
      await file.writeAsString(data);
      
      print('数据已成功保存到: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = String.fromCharCodes(
    Iterable.generate(
      10, 
      (_) => chars.codeUnitAt(random.nextInt(chars.length))
    )
  );
  
  return '${randomString}.dart';
}

/// 示例使用
void main() async {
  // 使用示例URL，您可以替换为任何有效的URL
  String url = 'https://httpbin.org/json'; // 这是一个测试API，返回JSON数据
  
  try {
    String fileName = await fetchAndSaveData(url);
    print('完成！数据已保存到文件: $fileName');
  } catch (e) {
    print('操作失败: $e');
  }
}