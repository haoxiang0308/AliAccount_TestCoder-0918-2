import 'dart:io';
import 'dart:math';

/// 模拟从网络获取数据的异步函数。
/// 在实际应用中，这里会使用 http 包进行网络请求。
Future<String> fetchDataFromNetwork() async {
  print('Fetching data from network...');
  // 模拟网络延迟
  await Future.delayed(Duration(seconds: 2));
  // 模拟返回的数据
  return '''
{
  "message": "Hello from the simulated network!",
  "timestamp": "${DateTime.now().toIso8601String()}",
  "random_number": ${Random().nextInt(100)}
}
''';
}

/// 将数据写入一个随机命名的 .dart 文件。
Future<void> writeDataToFile(String data) async {
  var random = Random();
  String randomFileName = 'data_output_${random.nextInt(10000)}.dart';
  print('Writing data to file: $randomFileName');
  File file = File(randomFileName);
  await file.writeAsString(data);
  print('Data successfully written to ${file.absolute.path}');
}

/// 主函数，协调获取数据和写入文件的过程。
Future<void> main() async {
  try {
    String data = await fetchDataFromNetwork();
    await writeDataToFile(data);
  } catch (e) {
    print('An error occurred: $e');
  }
}