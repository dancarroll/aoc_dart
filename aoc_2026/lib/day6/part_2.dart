import 'dart:io';
import 'dart:math';

import 'package:collection/collection.dart';

import 'shared.dart';

/// Following from Part 1, we need to figure out the actual orientation
/// and placement of the lights within the grid. We are given the coordinates
/// of three lights:
/// - Light 1: (47, 30)
/// - Light 2: (29, 59)
/// - Light 3: (56, 35)
///
/// Return the coordinates of light 2026.
Future<String> calculate(File file) async {
  final input = await loadData(file);

  // We know the input is a square grid, so we can find the corners by
  // looking for all lights with only two connections.
  final corners = input.entries
      .where((e) => e.value.connections.length == 2)
      .map((e) => e.value)
      .toList();
  assert(corners.length == 4, "Expect exactly four corners");

  final knownCoordinates = file.path.contains('real_data')
      ? {'1': Point(47, 30), '2': Point(29, 59), '3': Point(56, 35)}
      : {'1': Point(11, 20), '2': Point(10, 22), '3': Point(12, 20)};

  // We don't know the orientation of the grid, so try placing all four
  // corners in the starting (0,0) spot.
  for (final corner in corners) {
    // Start by calculating all distances from the first corner.
    final distancesFromA = <String, int>{};
    for (final light in input.entries) {
      distancesFromA[light.key] = shortestDistance(corner, light.value);
    }

    // Next, pick an adjacent corner (not the opposite corner!).
    final cornerDistancesFromA = distancesFromA.entries
        .where((e) => input[e.key]!.connections.length == 2)
        .toList();
    cornerDistancesFromA.sortBy((e) => e.value);

    // First corner will be in this list with distance 0, so try the second
    // and third elements. Along with the outer loop, this means we ultimately
    // try up to 8 combinations of the two bottom corners.
    for (final secondCornerIndex in [1, 2]) {
      final secondCorner = input[cornerDistancesFromA[secondCornerIndex].key]!;

      // We can also determine the height/width of the grid from those
      // corner-to-corner distances.
      final gridDimension = cornerDistancesFromA[secondCornerIndex].value;

      // Attempt to find the target coordinate using this combination. This
      // helper returns null if the calculated coordinates are inconsistent
      // with the known coordinates.
      final coordinates = findCoordinates(
        lightMap: input,
        distancesFromA: distancesFromA,
        gridDimension: gridDimension,
        secondCorner: secondCorner,
        targetId: file.path.contains('real_data') ? '2026' : '7',
        knownCoordinates: knownCoordinates,
      );
      if (coordinates != null) {
        return '${coordinates.x},${coordinates.y}';
      }
    }
  }

  throw StateError('No solution found!');
}

/// Attempts to find the coordinates of the light with id [targetId].
/// Calculates coordinates based on distances from two corners. Distances from
/// the first corner should be provided via [distancesFromA], and the second
/// corner should be provided in [secondCorner].
///
/// The given list of [knownCoordinates] will be used to determine whether the
/// two corners represent the bottom of the grid. If not, returns null. If
/// the corners are correct, then returns the coordinates of the target light.
Point<int>? findCoordinates({
  required Map<String, Light> lightMap,
  required Map<String, int> distancesFromA,
  required Light secondCorner,
  required int gridDimension,
  required String targetId,
  required Map<String, Point<int>> knownCoordinates,
}) {
  // Now calculate the distances from the second corner.
  final distancesFromB = <String, int>{};
  for (final light in lightMap.entries) {
    distancesFromB[light.key] = shortestDistance(secondCorner, light.value);
  }

  // Calculate the expected coordinates of the known lights.
  final coordinates = <String, Point<int>>{};
  for (final id in ['1', '2', '3', targetId]) {
    if (!lightMap.containsKey(id)) continue;

    // Calculate the coordinates by solving the linear equations:
    // distance(from A) = x + y
    // distance(from B) = (L - x) + y (where L is the grid dimension)
    final x = (distancesFromA[id]! - distancesFromB[id]! + gridDimension) / 2;
    final y = (distancesFromA[id]! + distancesFromB[id]! - gridDimension) / 2;
    coordinates[id] = Point(x.toInt(), y.toInt());
  }

  // Compare against the known coordinates.
  final offsets = knownCoordinates.entries.map(
    (e) => e.value - coordinates[e.key]!,
  );

  // If all offsets are equal, that means this grid layout is correct, and we
  // can return the calculated coordinates of the target light.
  if (offsets.toSet().length == 1) {
    return coordinates[targetId]! + offsets.first;
  }

  // Otherwise, this layout is inconsistent, so return null.
  return null;
}
