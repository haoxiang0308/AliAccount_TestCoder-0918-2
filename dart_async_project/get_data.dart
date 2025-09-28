import 'dart:io';
import 'dart:convert';
import 'dart:math';
import 'dart:convert' as convert;

/// Fetches data from a given URL and saves it to a file.
Future<void> fetchDataAndSave(String url, String filePath) async {
  try {
    print('Fetching data from $url...');
    final response = await HttpClient().getUrl(Uri.parse(url));
    final data = await response.close();

    if (data.statusCode == 200) {
      final responseBody = await data.transform(utf8.decoder).join();
      print('Data fetched successfully. Saving to $filePath...');
      await File(filePath).writeAsString(responseBody);
      print('Data saved successfully.');
    } else {
      throw Exception('Failed to load data. Status code: ${data.statusCode}');
    }
  } catch (e) {
    print('An error occurred: $e');
    rethrow; // Re-throw to be caught by the caller if needed.
  }
}

void main() async {
  // Example API that returns JSON data
  const String apiUrl = 'https://jsonplaceholder.typicode.com/posts/1';
  // Generate a random filename
  final random = Random.secure();
  final randomId = base64UrlEncode(List<int>.generate(8, (i) => random.nextInt(256))).replaceAll('=', '');
  final fileName = '/workspace/dart_async_project/data_$randomId.dart';

  await fetchDataAndSave(apiUrl, fileName);
}