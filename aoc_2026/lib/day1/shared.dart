import 'dart:io';

import 'package:collection/collection.dart';

/// Loads the data from the input file, which is a list of ids. Sorts the
/// values from smallest to largest.
Future<List<int>> loadData(File file) async {
  final lines = await file.readAsLines();

  final values = lines.map(int.tryParse).where((e) => e != null).map((e) => e!);
  final countMap = <int, int>{};
  for (final num in values) {
    countMap.update(num, (v) => v + 1, ifAbsent: () => 1);
  }

  return countMap.entries
      .sortedBy((entry) => entry.value)
      .map((entry) => entry.key)
      .toList();
}

/// Takes the first three values in the given iterable and multiplies them
/// together.
int multiplyFirstThreeValues(Iterable<int> values) =>
    values.take(3).fold(1, (result, value) => result * value);
