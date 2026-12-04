import 'dart:io';
import 'dart:math';

/// Represents the map from the problem, which is a set of points repesenting
/// trees in a forest, along with the overall height and width of the map.
final class Map {
  final Set<Point<int>> trees;
  final int height;
  final int width;

  Map(this.trees, {required this.height, required this.width});
}

/// Loads a map of trees from the given file, returning a set of
/// coordinates for each tree in the map.
Future<Map> loadData(File file) async {
  final lines = await file.readAsLines();

  int maxCols = 0;
  final trees = <Point<int>>{};
  for (int y = 0; y < lines.length; y++) {
    final row = lines[y];
    maxCols = max(maxCols, row.length);

    for (int x = 0; x < row.length; x++) {
      if (row[x] == '#') {
        trees.add(Point(x, y));
      }
    }
  }

  return Map(trees, height: lines.length, width: maxCols);
}
