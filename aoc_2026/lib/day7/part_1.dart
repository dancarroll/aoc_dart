import 'dart:io';

import 'shared.dart';

/// --- Day 7: Lava Flows ---
///
/// Given a list of location definitions, which include absolute, relative, and
/// "between" positions, resolve the locations in order to determine the x,y
/// coordinates of the location labeled "SHOVEL".
Future<String> calculate(File file) async {
  final input = await loadData(file);

  final location = findLocation(
    locationDefinitions: input,
    cachedLocations: {},
    target: 'SHOVEL',
  );

  return '${location.x},${location.y}';
}
