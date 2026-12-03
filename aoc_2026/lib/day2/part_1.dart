import 'dart:io';

import 'shared.dart';

/// --- Day 2: Fulminating Farmland ---
///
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

  return computeDistance(steps: input);
}
