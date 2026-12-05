import 'dart:io';

import 'package:aoc_shared/shared.dart';
import 'package:collection/collection.dart';

import 'shared.dart';

/// --- Day 5: Rhythmic Factory ---
///
/// Given a list of buttons on a microwave, each of which has a
/// specific behavior, determine all of the possible values you
/// can enter from any three button presses.
///
/// Return the sum of all possible values.
Future<int> calculate(File file) async {
  final input = await loadData(file);

  Set<int> possibleResults = {};
  for (final option in cartesianProductLazy(input, 3)) {
    possibleResults.add(executeButtonPresses(option));
  }

  return possibleResults.sum;
}
