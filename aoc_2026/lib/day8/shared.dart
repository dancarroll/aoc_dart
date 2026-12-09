import 'dart:io';

/// Load the password specification from the given file.
Future<PasswordSpec> loadData(File file) async {
  final lines = await file.readAsLines();

  final seed = lines[0].split(' ')[1];
  final start = int.parse(lines[1].split(' ')[2]);
  final length = int.parse(lines[2].split(' ')[2]);

  return PasswordSpec(seed, start, length);
}

final class PasswordSpec {
  /// Starting seed of the password generation algorithm.
  final String seed;

  /// Start position of the password substring (1-indexed).
  final int start;

  /// Length of the password within the generated characters.
  final int length;

  PasswordSpec(this.seed, this.start, this.length);
}
