import 'dart:io';
import 'dart:math';

/// Loads the list of labeled location definitions from the file.
Future<Map<String, List<Location>>> loadData(File file) async {
  final lines = await file.readAsLines();

  final locationMap = <String, List<Location>>{};
  for (final line in lines) {
    final parsed = _parseLine(line);
    locationMap.putIfAbsent(parsed.$1, () => []).add(parsed.$2);
  }

  return locationMap;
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
      id,
      match.namedGroup('preciseX')!,
      match.namedGroup('preciseY')!,
    );
  } else if (match.namedGroup('relative') != null) {
    location = RelativeLocation(
      id,
      match.namedGroup('relativeRef')!,
      match.namedGroup('relativeX')!,
      match.namedGroup('relativeY')!,
    );
  } else if (match.namedGroup('between') != null) {
    location = Between(
      id,
      match.namedGroup('between1')!,
      match.namedGroup('between2')!,
    );
  }

  return (id, location);
}

sealed class Location {
  final String id;

  Location(this.id);
}

final class PreciseLocation extends Location {
  final Point<int> point;

  PreciseLocation(super.id, String x, String y)
    : point = Point(int.parse(x), int.parse(y));

  @override
  String toString() => '$id is at ${point.x},${point.y}';
}

final class RelativeLocation extends Location {
  final String reference;
  final Point<int> relativeToRef;

  RelativeLocation(super.id, this.reference, String x, String y)
    : relativeToRef = Point(int.parse(x), int.parse(y));

  @override
  String toString() =>
      '$id is ${relativeToRef.x},${relativeToRef.y} from $reference';
}

final class Between extends Location {
  final String ref1;
  final String ref2;

  Between(super.id, this.ref1, this.ref2);

  @override
  String toString() => '$id is between $ref1 and $ref2';
}

/// Resolves the location for [target], using the location definitions provided
/// in the [locationDefinitions] map.
Point<int> findLocation({
  required Map<String, List<Location>> locationDefinitions,
  required Map<String, Point<int>> cachedLocations,
  required String target,
}) {
  if (!cachedLocations.containsKey(target)) {
    final locations = locationDefinitions[target]!;
    for (final location in locations) {
      if (location is PreciseLocation) {
        return location.point;
      } else if (location is RelativeLocation) {
        final resolvedLocation =
            findLocation(
              locationDefinitions: locationDefinitions,
              cachedLocations: cachedLocations,
              target: location.reference,
            ) +
            location.relativeToRef;
        cachedLocations[target] = resolvedLocation;
        return resolvedLocation;
      } else if (location is Between) {
        final location1 = findLocation(
          locationDefinitions: locationDefinitions,
          cachedLocations: cachedLocations,
          target: location.ref1,
        );
        final location2 = findLocation(
          locationDefinitions: locationDefinitions,
          cachedLocations: cachedLocations,
          target: location.ref2,
        );

        final x =
            ((location1.x - location2.x).abs() / 2).toInt() +
            min(location1.x, location2.x).toInt();
        final y =
            ((location1.y - location2.y).abs() / 2).toInt() +
            min(location1.y, location2.y).toInt();
        cachedLocations[target] = Point(x, y);
        return Point(x, y);
      }
    }
  }

  return cachedLocations[target]!;
}
