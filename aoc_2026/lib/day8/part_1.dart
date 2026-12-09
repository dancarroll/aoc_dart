import 'dart:io';

import 'shared.dart';

/// --- Day 8: Word Pass ---
///
/// Given a password algorithm, seed, and start/length values,
/// return the computed password.
///
/// Password is computed by iterating starting at N=1, continuing
/// until the password is long enough. At each iteration N, take
/// the N characters starting at position N (1-indexed), and
/// put them at the end of the string in reverse order.
///
/// Return the password, which is the substring of the specified
/// length, starting at the specified start position.
Future<String> calculate(File file) async {
  final input = await loadData(file);

  final buffer = input.seed.split('');
  int i = 0;
  while (buffer.length < input.start + input.length) {
    buffer.addAll(buffer.sublist(i, i + i + 1).reversed);
    i++;
  }

  return buffer.sublist(input.start - 1, input.start + input.length - 1).join();
}
