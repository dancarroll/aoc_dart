import 'dart:io';

/// Loads a list of barcodes from the file.
Future<Iterable<Barcode>> loadData(File file) async {
  final lines = await file.readAsLines();

  return lines.map(Barcode.fromString);
}

/// Represents a barcode from the problem.
final class Barcode {
  final String code;
  final List<Color> colorList;

  Barcode(this.code, this.colorList);

  factory Barcode.fromString(String code) {
    return Barcode(code, code.split('').map(Color.fromString).toList());
  }
}

enum Color {
  red,
  orange,
  yellow,
  green,
  blue,
  violet,
  wildcard;

  factory Color.fromString(String input) => switch (input) {
    'r' => red,
    'o' => orange,
    'y' => yellow,
    'g' => green,
    'b' => blue,
    'v' => violet,
    '?' => wildcard,
    _ => throw FormatException('Unexpected character {$input}'),
  };
}
