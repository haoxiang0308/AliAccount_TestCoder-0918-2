import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 模拟一个异步的网络数据获取函数
/// 在实际应用中，这里会使用 http 包发起网络请求
Future<Map<String, dynamic>> fetchNetworkData() async {
  // 模拟网络延迟
  await Future.delayed(Duration(seconds: 1));

  // 模拟从网络获取的数据
  final data = {
    'userId': Random().nextInt(100),
    'id': Random().nextInt(100),
    'title': 'Dart Async Example',
    'body': 'This data was fetched asynchronously and saved to a file.',
    'timestamp': DateTime.now().toIso8601String(),
  };

  print('Fetched data: $data');
  return data;
}

/// 主函数
void main() async {
  try {
    // 获取网络数据
    final data = await fetchNetworkData();

    // 将数据转换为 JSON 字符串
    final jsonString = JsonEncoder.withIndent('  ').convert(data);

    // 生成一个随机文件名
    final randomFileName = 'data_${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(1000)}.dart';

    // 定义文件路径
    final filePath = '/workspace/dart_async/$randomFileName';

    // 将数据写入文件
    final file = File(filePath);
    await file.writeAsString(jsonString);
    print('Data successfully saved to $filePath');

  } catch (e) {
    print('An error occurred: $e');
  }
}