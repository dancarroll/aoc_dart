import 'dart:io';

/// Loads a program from the given file. A program a list of characters
/// representing the next color to travel to.
Future<Iterable<Color>> loadData(File file) async {
  final lines = await file.readAsLines();

  return lines[0].split('').map(Color.fromString);
}

enum Color {
  red,
  orange,
  yellow,
  green,
  blue,
  violet;

  factory Color.fromString(String input) => switch (input) {
    'r' => red,
    'o' => orange,
    'y' => yellow,
    'g' => green,
    'b' => blue,
    'v' => violet,
    _ => throw FormatException('Unexpected character {$input}'),
  };
}
