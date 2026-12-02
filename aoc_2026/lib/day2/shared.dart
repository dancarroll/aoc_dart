import 'dart:io';

/// Loads a program from the given file. A program a list of characters
/// representing the next color to travel to.
Future<Iterable<Color>> loadData(File file) async {
  final lines = await file.readAsLines();

  return lines[0].split('').map(Color.fromString);
}

/// Computes the distance traveled from the [start] color after iterating
/// through each of the given [steps].
int computeDistance({required Iterable<Color> steps, Color start = Color.red}) {
  var totalDistance = 0;
  var curr = Color.red;
  for (final nextColor in steps) {
    var distance = nextColor.index - curr.index;
    if (distance <= 0) {
      distance += Color.values.length;
    }

    totalDistance += distance;
    curr = nextColor;
  }

  return totalDistance;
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

  @override
  String toString() => switch (this) {
    red => 'r',
    orange => 'o',
    yellow => 'y',
    green => 'g',
    blue => 'b',
    violet => 'v',
  };
}
