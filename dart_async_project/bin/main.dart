import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

/// Asynchronously fetches data from a URL and saves it to a randomly named .dart file.
Future<void> fetchDataAndSave() async {
  const String url = 'https://httpbin.org/json'; // Example public API

  try {
    print('Fetching data from $url...');
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print('Data fetched successfully: ${data['slideshow']['title']}');

      // Generate a random filename
      final randomNum = DateTime.now().millisecondsSinceEpoch;
      final filename = '/workspace/dart_async_project/bin/data_$randomNum.dart';

      print('Saving data to $filename...');
      final file = File(filename);
      await file.writeAsString('// Data fetched on: ${DateTime.now()}\n\nvar apiData = ${jsonEncode(data)};\n');
      print('Data saved successfully to $filename');
    } else {
      print('Failed to load data. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('An error occurred: $e');
  }
}

void main() async {
  await fetchDataAndSave();
}