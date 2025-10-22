import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchNetworkDataAndSave({
  required String url,
  String? directory,
}) async {
  // 导入http包（需要在pubspec.yaml中添加依赖）
  // 如果您想要一个不需要额外依赖的版本，请参考下面的HttpClient实现
  
  // 生成随机文件名
  String randomFileName = _generateRandomFileName();
  String filePath = directory != null 
      ? '$directory/$randomFileName.dart' 
      : '$randomFileName.dart';
  
  try {
    // 使用HttpClient获取网络数据（Dart内置）
    HttpClient client = HttpClient();
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('HTTP request failed with status: ${response.statusCode}');
    }
    
    // 读取响应内容
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 创建文件并写入数据
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('Data successfully saved to: $filePath');
    
    client.close();
    return filePath;
  } catch (e) {
    print('Error fetching or saving data: $e');
    rethrow;
  }
}

/// 使用dart:io中的HttpClient实现
/// 这个版本不依赖外部包
Future<String> fetchNetworkDataAndSaveWithHttpClient({
  required String url,
  String? directory,
}) async {
  String randomFileName = _generateRandomFileName();
  String filePath = directory != null 
      ? '$directory/$randomFileName.dart' 
      : '$randomFileName.dart';
  
  try {
    HttpClient client = HttpClient();
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('HTTP request failed with status: ${response.statusCode}');
    }
    
    String responseBody = await response.transform(utf8.decoder).join();
    
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('Data successfully saved to: $filePath');
    
    client.close();
    return filePath;
  } catch (e) {
    print('Error fetching or saving data: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  StringBuffer buffer = StringBuffer();
  
  for (int i = 0; i < 10; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return buffer.toString();
}

/// 示例使用方法
void main() async {
  try {
    // 示例：获取JSONPlaceholder API的数据
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchNetworkDataAndSaveWithHttpClient(
      url: url,
      directory: '/workspace',
    );
    print('File saved at: $savedFilePath');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}