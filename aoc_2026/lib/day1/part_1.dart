import 'dart:io';

import 'shared.dart';

/// Given a list of ids, find the three most common ids, and multiply
/// them together.
Future<int> calculate(File file) async {
  final input = await loadData(file);

  return multiplyFirstThreeValues(input.reversed);
}
