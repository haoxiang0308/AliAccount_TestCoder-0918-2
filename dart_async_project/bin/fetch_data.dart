import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

/// 异步函数，用于从URL获取JSON数据并保存到随机命名的.dart文件
Future<void> fetchAndSaveData() async {
  const String url = 'https://jsonplaceholder.typicode.com/todos/1';

  try {
    print('正在从 $url 获取数据...');
    // 发起GET请求
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      // 请求成功，解析JSON数据
      final Map<String, dynamic> data = jsonDecode(response.body) as Map<String, dynamic>;
      print('原始数据: $data');

      // 生成随机文件名
      final randomFileName = 'random_output_${DateTime.now().millisecondsSinceEpoch}.dart';

      // 将获取的数据格式化为Dart代码字符串
      final dartCode = '''
// 此文件由 fetch_data.dart 自动生成
// 数据来源: $url
// 生成时间: ${DateTime.now().toIso8601String()}

/// 从网络获取的示例数据
class FetchedData {
  final int userId;
  final int id;
  final String title;
  final bool completed;

  FetchedData({
    required this.userId,
    required this.id,
    required this.title,
    required this.completed,
  });

  /// 从JSON Map创建FetchedData实例
  factory FetchedData.fromJson(Map<String, dynamic> json) {
    return FetchedData(
      userId: json['userId'] as int,
      id: json['id'] as int,
      title: json['title'] as String,
      completed: json['completed'] as bool,
    );
  }
}

void main() {
  final data = FetchedData.fromJson(\$data);
  print('获取到的待办事项: \${data.title}, 是否完成: \${data.completed}');
}
''';

      // 将Dart代码字符串写入随机命名的文件
      final file = File(randomFileName);
      await file.writeAsString(dartCode);
      print('数据已成功保存到文件: $randomFileName');

    } else {
      // 服务器返回错误
      throw Exception('请求失败，状态码: \${response.statusCode}');
    }
  } catch (e) {
    // 捕获并打印错误
    print('发生错误: \$e');
  }
}

void main() async {
  await fetchAndSaveData();
}