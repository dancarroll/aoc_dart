import 'dart:io';

import 'shared.dart';

/// Following from Part 1, multiply the three least common values rather than
/// the three most common values.
Future<int> calculate(File file) async {
  final input = await loadData(file);

  return multiplyFirstThreeValues(input);
}
