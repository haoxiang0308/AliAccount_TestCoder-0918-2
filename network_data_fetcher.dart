import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// [url] - 要获取数据的网络URL
/// 返回生成的文件名
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HttpClient实例
    final client = HttpClient();
    
    // 发起网络请求
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    // 检查响应状态
    if (response.statusCode != 200) {
      throw HttpException('请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    
    // 关闭客户端
    client.close();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    
    // 创建文件并写入数据
    final file = File(randomFileName);
    await file.writeAsString(
      '// 数据获取时间: ${DateTime.now()}\n'
      '// 来源URL: $url\n\n'
      'const networkData = r\'\'\'\n'
      '${responseBody}\n'
      '\'\'\';\n',
    );
    
    print('数据已保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  }
}

// 使用示例
void main() async {
  try {
    // 示例：获取一个JSON API的数据
    final fileName = await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
    print('成功获取数据并保存到文件: $fileName');
  } catch (e) {
    print('操作失败: $e');
  }
}