import 'dart:io';

import 'shared.dart';

/// --- Day 4: Perilous Pier ---
///
/// Given "barcodes" that are just a list of colors (including wildcard
/// placeholders), determine the minimum number of instructions necessary
/// to print the barcode.
///
/// Instructions are a list of colors that will be executed in-order
/// as many times as necessary to print out the barcode in the correct order.
///
/// Calculate the minimum instruction size for all barcodes and return the sum.
Future<int> calculate(File file) async {
  final input = await loadData(file);

  int instructions = 0;
  for (final barcode in input) {
    final minInstructions = findMinInstructionsToCreateBarcode(barcode);
    instructions += minInstructions;
  }

  return instructions;
}
