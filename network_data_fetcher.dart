import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    print('Fetching data from: $url');
    
    // 设置请求头以避免403错误
    Map<String, String> headers = {
      'User-Agent': 'Dart/3.x Network Data Fetcher',
      'Accept': 'application/json',
    };
    
    // 获取网络数据
    final response = await http.get(Uri.parse(url), headers: headers);
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '/workspace/$randomFileName';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('Data successfully saved to: $filePath');
      return filePath;
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('Error occurred: $e');
    rethrow;
  }
}

/// 生成随机的.dart文件名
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

/// 示例用法
void main() async {
  try {
    // 示例：获取一个公开API的数据并保存
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('File saved at: $savedFilePath');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}