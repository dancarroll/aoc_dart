import 'dart:io';

import 'shared.dart';

/// Following from Part 1, treat the input as one long barcode (remove newlines)
/// rather than separate barcodes.
Future<int> calculate(File file) async {
  final input = await loadData(file);

  StringBuffer sb = StringBuffer()..writeAll(input.map((b) => b.code));
  final barcode = Barcode.fromString(sb.toString());

  return findMinInstructionsToCreateBarcode(barcode);
}
