import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

/// Fetches data from a public API and saves it to a randomly named .dart file.
Future<void> fetchDataAndSave() async {
  const String apiUrl = 'https://jsonplaceholder.typicode.com/posts/1';

  try {
    print('Fetching data from $apiUrl...');
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      print('Data fetched successfully: ${data['title']}');

      // Generate a random filename
      final String randomFileName = 'random_output_${DateTime.now().millisecondsSinceEpoch}.dart';

      // Format the data as Dart code
      final String dartCode = '''
// Auto-generated file: $randomFileName
// Fetched from: $apiUrl
// Timestamp: ${DateTime.now().toIso8601String()}

/// The data fetched from the API.
const Map<String, dynamic> fetchedData = ${_formatDataForDart(data)};

void main() {
  print('Fetched Title: \${fetchedData['title']}');
  print('Fetched Body: \${fetchedData['body']}');
}
''';

      // Write the formatted data to the random file
      final file = File('/workspace/dart_async_project/$randomFileName');
      await file.writeAsString(dartCode);
      print('Data saved to ${file.path}');

    } else {
      print('Failed to fetch data. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('An error occurred: $e');
  }
}

/// Helper function to format JSON data as a Dart literal string.
/// This is a simple implementation for basic types and maps/lists.
String _formatDataForDart(dynamic data) {
  if (data is Map<String, dynamic>) {
    final entries = data.entries.map((e) => "'${e.key}': ${_formatDataForDart(e.value)}").join(', ');
    return '{ $entries }';
  } else if (data is List) {
    final items = data.map(_formatDataForDart).join(', ');
    return '[ $items ]';
  } else if (data is String) {
    return "'$data'";
  } else {
    return data.toString();
  }
}

void main() async {
  await fetchDataAndSave();
}