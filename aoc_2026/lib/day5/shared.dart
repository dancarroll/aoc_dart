import 'dart:io';

/// Loads the definition of microwave buttons from the given [file].
Future<List<Button>> loadData(File file) async {
  final lines = await file.readAsLines();

  return _parseLine(lines[0]);
}

/// Parses a string into an ordered list of buttons.
/// [9] [*9] [/2] [1->9] [oct] [bksp]
List<Button> _parseLine(String line) {
  final regex = RegExp(
    // First group: match [9]
    r'(?<add>\[(?<addNum>\d)\])'
    // Second group: match [*9]
    r"|(?<mult>\[\*(?<multNum>\d)\])"
    // Third group: match [/9]
    r"|(?<div>\[/(?<divNum>\d)\])"
    // Fourth group: match [1->9]
    r"|(?<replace>\[(?<first>\d)->(?<second>\d)\])"
    // Fifth group: match [oct]
    r'|(?<octal>\[oct\])'
    // Sixth group: match [bksp]
    r'|(?<backspace>\[bksp\])',
  );

  return regex.allMatches(line).map(_parseButton).toList();
}

/// Parses a button from a regular expression match.
Button _parseButton(RegExpMatch match) {
  if (match.namedGroup('add') != null) {
    return AddDigit(match.namedGroup('addNum').toString());
  } else if (match.namedGroup('mult') != null) {
    return Multiply(match.namedGroup('multNum').toString());
  } else if (match.namedGroup('div') != null) {
    return Divide(match.namedGroup('divNum').toString());
  } else if (match.namedGroup('replace') != null) {
    return Replace(
      match.namedGroup('first').toString(),
      match.namedGroup('second').toString(),
    );
  } else if (match.namedGroup('octal') != null) {
    return Octal();
  } else if (match.namedGroup('backspace') != null) {
    return Backspace();
  }

  throw Exception('unexpected group');
}

abstract class Button {
  int execute(int num);
}

final class AddDigit extends Button {
  final int digit;

  AddDigit(String digitStr) : digit = int.parse(digitStr);

  @override
  int execute(int input) => input * 10 + digit;
}

final class Multiply extends Button {
  final int num;

  Multiply(String numStr) : num = int.parse(numStr);

  @override
  int execute(int input) => input * num;
}

final class Divide extends Button {
  final int num;

  Divide(String numStr) : num = int.parse(numStr);

  @override
  int execute(int input) => (input / num).toInt();
}

final class Replace extends Button {
  final String target;
  final String replacement;

  Replace(this.target, this.replacement);

  @override
  int execute(int input) =>
      int.parse(input.toString().replaceAll(target, replacement));
}

final class Octal extends Button {
  @override
  int execute(int input) => int.parse(input.toRadixString(8));
}

final class Backspace extends Button {
  @override
  int execute(int input) => (input / 10).toInt();
}

/// Executes the provided button presses and returns the end value on the
/// microwave display.
int executeButtonPresses(Iterable<Button> buttons, {int startingValue = 0}) {
  int value = 0;
  for (final button in buttons) {
    value = button.execute(value);
  }
  return value;
}
