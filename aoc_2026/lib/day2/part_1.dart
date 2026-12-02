import 'dart:io';

import 'shared.dart';

/// Given a series of waypoints in the following order:
/// - r - red
/// - o - orange
/// - y - yellow
/// - g - green
/// - b - blue
/// - v - violet
///
/// In infinitely repeating order (e.g. "roygbvroygbvroygbvroygbv..."), and
/// a program that indicates the sequence of colors to travel to, calculate the
/// total travel distance of the program.
Future<int> calculate(File file) async {
  final input = await loadData(file);

  var totalDistance = 0;
  var curr = Color.red;
  for (final nextColor in input) {
    var distance = nextColor.index - curr.index;
    if (distance <= 0) {
      distance += Color.values.length;
    }

    totalDistance += distance;
    curr = nextColor;
  }

  return totalDistance;
}
