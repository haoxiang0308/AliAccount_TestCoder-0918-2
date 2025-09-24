import 'dart:convert';
import 'dart:io';

/// 模拟一个异步网络请求函数，获取JSON数据
Future<Map<String, dynamic>> fetchNetworkData() async {
  // 模拟网络延迟
  await Future.delayed(Duration(seconds: 1));

  // 返回模拟的JSON数据
  return {
    'title': 'Async Data Fetch Result',
    'data': [
      {'id': 1, 'name': 'Item 1'},
      {'id': 2, 'name': 'Item 2'},
      {'id': 3, 'name': 'Item 3'},
    ],
    'timestamp': DateTime.now().toIso8601String(),
  };
}

/// 主函数
void main() async {
  print('Starting async network fetch...');
  try {
    final data = await fetchNetworkData();
    print('Data fetched successfully:');
    print(jsonEncode(data));

    // 将数据保存到文件
    final fileName = 'fetched_data_${DateTime.now().millisecondsSinceEpoch}.json';
    final file = File(fileName);
    await file.writeAsString(jsonEncode(data));
    print('\nData saved to $fileName');
  } catch (e) {
    print('An error occurred: $e');
  }
}