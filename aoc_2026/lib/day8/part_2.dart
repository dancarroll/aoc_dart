import 'dart:io';

import 'shared.dart';

///
Future<int> calculate(File file) async {
  final input = await loadData(file);

  return input.seed.isNotEmpty ? 0 : -1;
}
