import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveData(String url) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发起网络请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = generateRandomFileName();
      
      // 将数据写入文件
      File file = File(randomFileName);
      await file.writeAsString(response.body);
      
      print('数据已成功保存到: $randomFileName');
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)])
      .join();
  
  return '/workspace/${randomString}.dart';
}

/// 示例使用
void main() async {
  // 示例：获取一个公开API的数据并保存
  try {
    // 这里使用JSONPlaceholder API作为示例
    String fileName = await fetchAndSaveData('https://jsonplaceholder.typicode.com/posts/1');
    print('完成！文件已保存为: $fileName');
  } catch (e) {
    print('主函数执行出错: $e');
  }
  
  // 也可以使用其他URL
  try {
    String fileName = await fetchAndSaveData('https://httpbin.org/json');
    print('完成！文件已保存为: $fileName');
  } catch (e) {
    print('第二个请求执行出错: $e');
  }
}