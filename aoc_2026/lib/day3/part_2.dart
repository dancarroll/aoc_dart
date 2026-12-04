import 'dart:io';
import 'dart:math';

import 'shared.dart';

/// Following from Part 1, also need to account for rotated squares
/// like the following:
///
/// .#...
/// ....#
/// .....
/// #....
/// ...#.
Future<int> calculate(File file) async {
  final map = await loadData(file);

  int count = 0;
  for (final point in map.trees) {
    count += countRotatedSquaresFromOnePoint(map: map, topLeft: point);
  }

  return count;
}

/// Given one point, find the other points that could represent the top edge of
/// a square. This top edge may be diagonal.
int countRotatedSquaresFromOnePoint({
  required Map map,
  required Point<int> topLeft,
}) {
  int count = 0;

  // Unlike Part 1, we also need to iterate across multiple rows. However, we
  // don't have to iterate through the entire height. For every row we drop
  // down to find a possible top-right tree, we would need to kick out to the
  // left for the bottom-left corner.
  for (int y = topLeft.y; y <= topLeft.y + topLeft.x; y++) {
    for (int x = topLeft.x + 1; x < map.width; x++) {
      final topRight = Point(x, y);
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
  }

  return count;
}
