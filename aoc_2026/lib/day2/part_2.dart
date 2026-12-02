import 'dart:io';

import 'package:collection/collection.dart';

import 'shared.dart';

/// Following from part 1, rather than running through each step in the program
/// input, rearrange the given steps such that they will maximize the distance
/// traveled. Return this maximum distance.
Future<int> calculate(File file) async {
  final input = await loadData(file);

  // In order to maximize distance, we just need to order all of the steps based
  // on information we know upfront. Since we start on red, it's best to order
  // all of the red steps first (which gives the max per-step distance of 6).
  // Then, one the reds are finished, we would want to select in reverse order,
  // which means violet (5 steps from red), blue (4 steps from red), etc.
  //
  // This call all be ordered upfront, it doesn't need to be recomputed after
  // processing each step. For example, let's says we took input "obbvb", which
  // would then sort to "vbbbo". After moving to violet, the next step is blue,
  // which is distance 5 from violet (the max distance other than traveling to
  // the next of the same color).
  final sortedInput = input
      .sortedBy(
        (color) => switch (color) {
          // Since we start on red, and want to use the red steps first, this
          // gets sorted differently than its index number. Put it at the end,
          // since the list gets reversed below (descending order).
          Color.red => 1000,
          // The rest of the colors can be treated normally, since ultimately
          // the list is being sorted in descending order.
          _ => color.index,
        },
      )
      .reversed;

  return computeDistance(steps: sortedInput);
}
