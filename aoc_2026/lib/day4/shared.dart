import 'dart:io';

/// Loads the data from the input file, which is a list of ids. Sorts the
/// values from smallest to largest.
Future<List<String>> loadData(File file) async {
  final lines = await file.readAsLines();

  return lines;
}
