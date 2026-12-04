import 'dart:io';
import 'dart:math';

import 'shared.dart';

/// --- Day 3: Foggy Forest ---
///
/// Given a map with markers indicating trees, count how many squares
/// can be found with four points being aligned along the grid. Squares
/// can overlap, for example:
///
/// ###
/// ###
/// ###
///
/// has five squares. The four corners make a 3x3 square, and then there are
/// four separate 2x2 squares from each corner.
///
/// Return the total number of squares in the map.
Future<int> calculate(File file) async {
  final map = await loadData(file);

  int count = 0;
  for (final point in map.trees) {
    count += countSquaresFromOnePoint(map: map, topLeft: point);
  }

  return count;
}

/// Given one point, find the other points along the same row that could
/// represent the top edge of a square.
int countSquaresFromOnePoint({required Map map, required Point<int> topLeft}) {
  int count = 0;

  for (int x = topLeft.x + 1; x < map.width; x++) {
    final topRight = Point(x, topLeft.y);
    if (map.trees.contains(topRight)) {
      if (doesSquareExistFromTwoPoints(
        map: map,
        topLeft: topLeft,
        topRight: topRight,
      )) {
        count++;
      }
    }
  }

  return count;
}

/// Given two points, determine if a a square exists in the map.
bool doesSquareExistFromTwoPoints({
  required Map map,
  required Point<int> topLeft,
  required Point<int> topRight,
}) {
  final int delta = topRight.x - topLeft.x;
  final bottomLeft = Point(topLeft.x, topLeft.y + delta);
  final bottomRight = Point(topRight.x, topRight.y + delta);

  return map.trees.containsAll([bottomLeft, bottomRight]);
}
