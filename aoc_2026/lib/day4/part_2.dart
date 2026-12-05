import 'dart:io';

import 'shared.dart';

///
Future<int> calculate(File file) async {
  final input = await loadData(file);

  StringBuffer sb = StringBuffer()..writeAll(input.map((b) => b.code));
  final barcode = Barcode.fromString(sb.toString());

  return findMinInstructionsToCreateBarcode(barcode);
}
