import 'dart:collection';
import 'dart:io';

import 'package:collection/collection.dart';

import 'shared.dart';

/// --- Day 6: Obscured Airfield ---
///
/// Given an input listing ids of lights, and the list of other lights
/// they are connected to, find and return the id of the middle light.
/// Lights are guaranteed to be laid out in a square grid.
Future<int> calculate(File file) async {
  final input = await loadData(file);

  // We know the input is a square grid, so we can find the corners by
  // looking for all lights with only two connections.
  final corners = input.entries
      .where((e) => e.value.connections.length == 2)
      .map((e) => e.value)
      .toList();
  assert(corners.length == 4, "Expect exactly four corners");

  // The middle should be reachable in half the distance of the furthest
  // light. There could be many lights with this distance, so we check these
  // distances from two differnt corners.
  final middleDistanceLightsFromFirstCorner =
      middleDistanceLights(input.values, corners[0])
      // The 3x3 sample case is a bit unique, as the middle and two other
      // corners are both reachable in two connections from a corner.
      // Filter out any corners from this set to accommodate this special case.
      .whereNot(corners.contains);
  final middleDistanceLightsFromSecondCorner = middleDistanceLights(
    // Since we already know the set of candidate lights, we don't need to
    // calculate distance to all lights from the second corner, just the
    // candidates.
    middleDistanceLightsFromFirstCorner,
    corners[1],
  );

  assert(
    middleDistanceLightsFromSecondCorner.length == 1,
    'Expect only one element remaining',
  );
  return int.parse(middleDistanceLightsFromSecondCorner.first.id);
}

/// Calculate the shortest distance from [start] to [end] in based on the lights
/// and connections represented in [lightMap].
int shortestDistance(Light start, Light end) {
  if (start == end) return 0;

  final queue = Queue<(Light, int)>()..add((start, 0));
  final visited = {start};

  while (queue.isNotEmpty) {
    final (current, distance) = queue.removeFirst();
    for (final neighbor in current.connections) {
      if (neighbor == end) {
        return distance + 1;
      }

      if (visited.add(neighbor)) {
        queue.add((neighbor, distance + 1));
      }
    }
  }

  throw StateError('Did not find path between {start} and {end}');
}

/// Calculates the distance from [start] to all lights in [lightMap]. Finds the
/// halfway distance point, and returns all lights that are reachable in that
/// distance.
Iterable<Light> middleDistanceLights(Iterable<Light> lights, Light start) {
  final distancesFromStart = [
    for (final light in lights) (light, shortestDistance(start, light)),
  ];
  distancesFromStart.sortBy((r) => r.$2);

  final middleDistance =
      distancesFromStart[(distancesFromStart.length / 2).toInt()];

  return distancesFromStart
      .where((r) => r.$2 == middleDistance.$2)
      .map((r) => r.$1);
}
