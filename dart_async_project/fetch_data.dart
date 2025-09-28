import 'dart:io';
import 'dart:convert';

Future<void> fetchDataAndSaveToFile() async {
  final url = Uri.parse('https://httpbin.org/json'); // A public API for testing
  try {
    print('Fetching data from $url...');
    final response = await HttpClient().getUrl(url);
    final data = await response.close();
    final responseBody = await data.transform(utf8.decoder).join();

    if (data.statusCode == 200) {
      print('Data fetched successfully. Saving to file...');
      // Generate a random filename
      final random = DateTime.now().millisecondsSinceEpoch;
      final fileName = '/workspace/dart_async_project/data_$random.dart';
      final file = File(fileName);
      await file.writeAsString(responseBody);
      print('Data saved to $fileName');
    } else {
      print('Failed to fetch data. Status code: ${data.statusCode}');
    }
  } catch (e) {
    print('An error occurred: $e');
  }
}

void main() async {
  await fetchDataAndSaveToFile();
}