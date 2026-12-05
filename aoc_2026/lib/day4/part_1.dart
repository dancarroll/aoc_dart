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

/// Calculate the minimum instruction set necessary to print out the given
/// barcode.
int findMinInstructionsToCreateBarcode(Barcode barcode) {
  for (int i = 1; i <= barcode.colorList.length; i++) {
    final candidate = barcode.colorList.sublist(0, i);
    if (doesCandidateFitCode(candidate, barcode)) {
      return candidate.length;
    }
  }

  // We should always be able to find an instruction set of the same length
  // as the barcode. If we reach here, something has gone terribly wrong.
  throw StateError(
    'Failed to find any instruction set for barcode ${barcode.code}',
  );
}

/// Check whether the given candidate instructions can be used to print the
/// given barcode.
bool doesCandidateFitCode(List<Color> candidate, Barcode barcode) {
  for (
    int barcodeIndex = 0;
    barcodeIndex < barcode.colorList.length;
    barcodeIndex += candidate.length
  ) {
    for (
      int candidateIndex = 0;
      candidateIndex < candidate.length;
      candidateIndex++
    ) {
      if (barcodeIndex + candidateIndex >= barcode.colorList.length) {
        // We reached the end of the barcode, and didn't fail any checks, so
        // this candidate must be a fit.
        return true;
      }

      final currCandidate = candidate[candidateIndex];
      final currBarcode = barcode.colorList[barcodeIndex + candidateIndex];

      // If the colors match, continue to the next spot.
      if (currCandidate == currBarcode) {
        continue;
      }

      // If the current barcode spot is a wildcard, then it doesn't matter
      // what the candidate instruction is.
      if (currBarcode == Color.wildcard) {
        continue;
      }

      // If the current candidate color is still a wildcard, claim it based on
      // the target barcode position (which may also be a wildcard). It then
      // serves as a match, so continue to the next spot.
      if (currCandidate == Color.wildcard) {
        candidate[candidateIndex] = currBarcode;
        continue;
      }

      // Otherwise, we don't have a match at this position, so the candidate
      // does not fit the barcode.
      return false;
    }
  }

  // If we reached the end, candidate should fit.
  return true;
}
