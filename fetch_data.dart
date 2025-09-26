import 'dart:io';
import 'dart:convert';
import 'dart:math';

Future<void> fetchAndSaveData() async {
  // Simulate fetching data from a network request
  final data = await Future.delayed(
    const Duration(seconds: 1),
    () => {'message': 'Hello from the network!', 'timestamp': DateTime.now().toIso8601String()},
  );

  // Convert the data to a string representation
  final dataString = '// Generated file\n\nfinal networkData = ${jsonEncode(data)};\n';

  // Generate a random filename
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final random = Random();
  final randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join('');
  final fileName = '${randomString}_network_data.dart';

  // Write the data to the file
  final file = File(fileName);
  await file.writeAsString(dataString);

  print('Data saved to $fileName');
}

void main() async {
  await fetchAndSaveData();
}
