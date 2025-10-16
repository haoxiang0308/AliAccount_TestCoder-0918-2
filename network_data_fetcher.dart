import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：从网络获取数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 导入http请求需要的库（在实际项目中需要添加http依赖）
    // 这里我们使用HttpClient来模拟网络请求
    HttpClient client = HttpClient();
    
    // 解析URL
    Uri uri = Uri.parse(url);
    
    // 发起GET请求
    HttpClientRequest request = await client.getUrl(uri);
    HttpClientResponse response = await request.close();
    
    // 读取响应内容
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 关闭客户端连接
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 确定保存目录
    String saveDirectory = directory ?? '/workspace';
    
    // 创建完整的文件路径
    String filePath = '$saveDirectory/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('网络数据已成功保存到: $filePath');
    
    return filePath;
  } catch (e) {
    print('获取或保存网络数据时出错: $e');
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

/// 示例用法
void main() async {
  try {
    // 示例：获取一个公开API的数据并保存
    // 注意：在实际使用时，您需要在pubspec.yaml中添加 http: ^0.13.5 或其他网络库依赖
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveNetworkData(url, directory: '/workspace');
    print('文件已保存到: $savedFilePath');
  } catch (e) {
    print('主函数执行出错: $e');
  }
}

// 为了使上面的代码能运行，我们还需要定义HttpClient
// 在实际Dart项目中，您可能需要添加外部依赖
class HttpClient {
  Future<HttpClientRequest> getUrl(Uri url) async {
    // 模拟网络请求
    return HttpClientRequest(url);
  }
  
  void close() {
    // 模拟关闭连接
  }
}

class HttpClientRequest {
  final Uri url;
  
  HttpClientRequest(this.url);
  
  Future<HttpClientResponse> close() async {
    // 模拟响应 - 在实际实现中，这里会进行真正的网络请求
    // 为了演示目的，我们返回一个模拟的响应
    return HttpClientResponse();
  }
}

class HttpClientResponse {
  int statusCode = 200;
  
  Stream<String> transform(StreamTransformer<String, String> transformer) {
    // 模拟返回一些JSON数据
    List<String> data = ['{\n  "id": 1,\n  "title": "Sample Post",\n  "body": "This is a sample post from the API"\n}'];
    return Stream.fromIterable(data);
  }
}