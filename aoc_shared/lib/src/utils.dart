const int maxInt = -1 >>> 1;

List<(T, T)> pairs<T>(List<T> items) {
  List<(T, T)> records = [];
  for (int i = 0; i < items.length - 1; i++) {
    for (int j = i + 1; j < items.length; j++) {
      records.add((items[i], items[j]));
    }
  }
  return records;
}

Iterable<(T, T)> pairsLazy<T>(List<T> items) sync* {
  for (int i = 0; i < items.length - 1; i++) {
    for (int j = i + 1; j < items.length; j++) {
      yield (items[i], items[j]);
    }
  }
}

List<(T, T)> orderedPairs<T>(List<T> items) {
  List<(T, T)> records = [];
  for (final itemA in items) {
    for (final itemB in items) {
      records.add((itemA, itemB));
    }
  }
  return records;
}

List<(T, T)> pairsFromIterables<T>(Iterable<T> one, Iterable<T> two) {
  List<(T, T)> records = [];
  for (final itemA in one) {
    for (final itemB in two) {
      records.add((itemA, itemB));
    }
  }
  return records;
}

Iterable<List<T>> cartesianProductLazy<T>(Iterable<T> items, int k) sync* {
  if (k < 0) return;
  if (k == 0) {
    yield [];
    return;
  }

  for (final item in items) {
    for (final rest in cartesianProductLazy(items, k - 1)) {
      yield [item, ...rest];
    }
  }
}
