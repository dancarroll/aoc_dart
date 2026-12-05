import 'dart:collection';
import 'dart:io';

import 'package:collection/collection.dart';

import 'shared.dart';

/// Following from Part 1, rather than being limited to any combination of
/// three button presses, determine all of the possible values that can
/// be reached from any arbitrary number of button presses.
///
/// One additional rule has been added: the microwave display can never
/// go above four digits. Any button press that would make the display go
/// above four digits is a no-op.
///
/// Return the sum of all possible values that can be reached.
Future<int> calculate(File file) async {
  final input = await loadData(file);

  return reachableNumbers(start: 0, maxValue: 9999, buttons: input).sum;
}

/// Calculate the set of reachable numbers from the given start value, max
/// value, and list of buttons that can be pressed to alter the start value.
Set<int> reachableNumbers({
  required int start,
  required int maxValue,
  required List<Button> buttons,
}) {
  // Keep track of all values that have been reached, to avoid duplicating work.
  // This is especially important as it protects against infinite paths that
  // never change the value (e.g. at zero, dividing by anything stays at zero).
  final reached = <int>{};

  // Before a BFS from the start value (typically zero).
  final queue = Queue<int>()..add(start);
  while (queue.isNotEmpty) {
    final current = queue.removeFirst();

    // If we've gone over the max allowed value, or are at a value that has
    // already been processed, stop this branch.
    if (current > maxValue || !reached.add(current)) {
      continue;
    }

    // Add the result of each button process to the queue, and continue
    // iterating.
    for (final button in buttons) {
      queue.add(button.execute(current));
    }
  }

  return reached;
}
