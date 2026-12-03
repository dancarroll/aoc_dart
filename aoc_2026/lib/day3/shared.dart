import 'dart:io';

/// 
Future<Iterable<String>> loadData(File file) async {
  final lines = await file.readAsLines();

  return lines;
}
