import 'package:aoc_shared/shared.dart';
import 'package:aoc_2026/day7/part_1.dart' as part1;
import 'package:aoc_2026/day7/part_2.dart' as part2;
import 'package:test/test.dart';

void main() {
  final year = Year.y2026;
  final day = Day.day7;

  group('sample data', tags: 'sample-data', () {
    final resources = Resources.sample;
    final file = resources.file(year, day);

    test('part1', () async {
      expect(await part1.calculate(file), '10185,13797');
    });

    test('part2', () async {
      expect(await part2.calculate(file), '-1');
    });
  });

  group('real data', tags: 'real-data', () {
    final resources = Resources.real;
    final file = resources.file(year, day);

    test('part1', () async {
      expect(await part1.calculate(file), '19811,18879');
    });

    test('part2', () async {
      expect(await part2.calculate(file), '16335,17193');
    });
  });
}
