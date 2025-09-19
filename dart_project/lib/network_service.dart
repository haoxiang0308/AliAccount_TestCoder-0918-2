import 'dart:convert';
import 'package:http/http.dart' as http;

/// 异步函数，用于从指定URL获取数据。
/// 成功时返回解码后的JSON数据，失败时返回null。
Future<Map<String, dynamic>?> fetchData(String url) async {
  try {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      // 如果服务器返回成功状态码，则解析JSON
      return jsonDecode(response.body);
    } else {
      // 如果服务器返回错误状态码，则打印错误信息
      print('Failed to load data: ${response.statusCode}');
      return null;
    }
  } catch (e) {
    // 捕获网络请求过程中的任何异常
    print('Error occurred while fetching data: $e');
    return null;
  }
}

/// 示例主函数，演示如何调用fetchData
void main() async {
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  Map<String, dynamic>? data = await fetchData(url);

  if (data != null) {
    print('Data fetched successfully:');
    print(data);
  } else {
    print('Failed to fetch data.');
  }
}