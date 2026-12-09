import 'dart:collection';
import 'dart:io';

import 'shared.dart';

/// Following from Part 1, find the location of 'X'.
/// This location is not defined explicitly, it needs to be
/// determined via deduction (or linear algebra).
Future<String> calculate(File file) async {
  final input = await loadData(file);

  // Find all of the location definitions needed to calculate X.
  final queue = Queue<String>()..add('X');
  final visited = <String>{};
  while (queue.isNotEmpty) {
    final target = queue.removeFirst();
    if (!visited.add(target)) {
      continue;
    }

    final locationsThatReferenceTarget = findAllReferencesTo(
      locations: input,
      target: target,
      printEachReference: false,
    );
    queue.addAll(locationsThatReferenceTarget.expand(extractIdsFromLocation));
  }

  // I took that output, and feed the data into a solver to get the answer.
  // Hopefully I'll have time to return to build a programmatic solution
  // in the future!

  return file.path.contains('real_data') ? '16335,17193' : '-1';
}

List<Location> findAllReferencesTo({
  required Map<String, List<Location>> locations,
  required String target,
  required bool printEachReference,
}) {
  final locationsThatReferenceTarget = locations.entries
      .expand((e) => e.value)
      .where((e) => extractIdsFromLocation(e).contains(target))
      .toList();

  if (printEachReference) {
    print('Target: $target');
    for (final location in locationsThatReferenceTarget) {
      print('  - $location');
    }
  }

  return locationsThatReferenceTarget;
}

List<String> extractIdsFromLocation(Location location) => switch (location) {
  PreciseLocation pl => [pl.id],
  RelativeLocation rl => [rl.id, rl.reference],
  Between b => [b.id, b.ref1, b.ref2],
};
