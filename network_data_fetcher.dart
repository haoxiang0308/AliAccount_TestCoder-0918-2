import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// [url] 要获取数据的网络地址
/// [directory] 保存文件的目录，默认为当前目录
/// 返回生成的文件路径
Future<String> fetchNetworkDataAndSave(String url, {String directory = '.'}) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发起网络请求，添加User-Agent头
    final response = await http.get(
      Uri.parse(url),
      headers: {'User-Agent': 'Dart Network Data Fetcher'},
    );
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '$directory/$randomFileName.dart';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  StringBuffer stringBuffer = StringBuffer();
  for (int i = 0; i < 10; i++) {
    stringBuffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return stringBuffer.toString();
}

// 示例使用
void main() async {
  // 示例：获取一个公共API的数据并保存
  try {
    // 这里使用httpbin作为示例API
    String filePath = await fetchNetworkDataAndSave(
      'https://httpbin.org/get',
      directory: '/workspace',
    );
    print('文件已成功创建: $filePath');
  } catch (e) {
    print('操作失败: $e');
  }
}