import 'dart:io';
import 'dart:math';
import 'dart:convert';

/// 模拟从网络获取数据的异步函数。
/// 在实际应用中，这里会使用 http 包进行网络请求。
Future<String> fetchDataFromNetwork() async {
  // 模拟网络延迟
  await Future.delayed(Duration(seconds: 1));
  // 模拟获取到的数据
  return jsonEncode({
    'title': 'Sample Data',
    'content': 'This is the data fetched from the network.',
    'timestamp': DateTime.now().toIso8601String(),
  });
}

/// 生成一个随机的文件名。
String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random rnd = Random();
  String randomString = String.fromCharCodes(
    Iterable.generate(10, (_) => chars.codeUnitAt(rnd.nextInt(chars.length))),
  );
  return '${randomString}.dart';
}

/// 主函数，执行数据获取和文件写入。
Future<void> main() async {
  try {
    print('Fetching data...');
    String data = await fetchDataFromNetwork();
    print('Data fetched successfully.');

    String fileName = generateRandomFileName();
    print('Writing data to file: $fileName');

    File file = File(fileName);
    await file.writeAsString(data);
    print('Data successfully written to $fileName');
  } catch (e) {
    print('An error occurred: $e');
  }
}