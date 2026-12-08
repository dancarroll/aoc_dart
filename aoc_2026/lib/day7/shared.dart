import 'dart:io';
import 'dart:math';

/// Loads the list of labeled location definitions from the file.
Future<Map<String, Location>> loadData(File file) async {
  final lines = await file.readAsLines();

  return {for (final record in lines.map(_parseLine)) record.$1: record.$2};
}

/// Parse an individual line, which defines one location.
(String, Location) _parseLine(String line) {
  final regex = RegExp(
    r'(?<id>\w+) '
    r'(?:'
    r'(?<precise>is at (?<preciseX>-?\d+),(?<preciseY>-?\d+))'
    r'|(?<relative>is (?<relativeX>[+-]?\d+),(?<relativeY>[+-]?\d+) from (?<relativeRef>\w+))'
    r'|(?<between>is between (?<between1>\w+) and (?<between2>\w+))'
    r')',
  );

  final match = regex.firstMatch(line)!;
  final id = match.namedGroup('id')!;
  late Location location;
  if (match.namedGroup('precise') != null) {
    location = PreciseLocation(
      match.namedGroup('preciseX')!,
      match.namedGroup('preciseY')!,
    );
  } else if (match.namedGroup('relative') != null) {
    location = RelativeLocation(
      match.namedGroup('relativeRef')!,
      match.namedGroup('relativeX')!,
      match.namedGroup('relativeY')!,
    );
  } else if (match.namedGroup('between') != null) {
    location = Between(
      match.namedGroup('between1')!,
      match.namedGroup('between2')!,
    );
  }

  return (id, location);
}

abstract class Location {}

final class PreciseLocation extends Location {
  final Point<int> point;

  PreciseLocation(String x, String y)
    : point = Point(int.parse(x), int.parse(y));
}

final class RelativeLocation extends Location {
  final String reference;
  final Point<int> relativeToRef;

  RelativeLocation(this.reference, String x, String y)
    : relativeToRef = Point(int.parse(x), int.parse(y));
}

final class Between extends Location {
  final String ref1;
  final String ref2;

  Between(this.ref1, this.ref2);
}
