import 'dart:io';
import 'dart:math';

import 'shared.dart';

/// --- Day 7: Lava Flows ---
///
/// Given a list of location definitions, which include absolute, relative, and
/// "between" positions, resolve the locations in order to determine the x,y
/// coordinates of the location labeled "SHOVEL".
Future<String> calculate(File file) async {
  final input = await loadData(file);

  final location = findLocation(locationDefinitions: input, target: 'SHOVEL');

  return '${location.x},${location.y}';
}

/// Resolves the location for [target], using the location definitions provided
/// in the [locationDefinitions] map.
Point<int> findLocation({
  required Map<String, Location> locationDefinitions,
  required String target,
}) {
  final location = locationDefinitions[target]!;
  if (location is PreciseLocation) {
    return location.point;
  } else if (location is RelativeLocation) {
    final resolvedLocation =
        findLocation(
          locationDefinitions: locationDefinitions,
          target: location.reference,
        ) +
        location.relativeToRef;
    return resolvedLocation;
  } else if (location is Between) {
    final location1 = findLocation(
      locationDefinitions: locationDefinitions,
      target: location.ref1,
    );
    final location2 = findLocation(
      locationDefinitions: locationDefinitions,
      target: location.ref2,
    );

    final x =
        ((location1.x - location2.x).abs() / 2).toInt() +
        min(location1.x, location2.x).toInt();
    final y =
        ((location1.y - location2.y).abs() / 2).toInt() +
        min(location1.y, location2.y).toInt();
    return Point(x, y);
  }

  throw StateError('Unexpected location $location');
}
