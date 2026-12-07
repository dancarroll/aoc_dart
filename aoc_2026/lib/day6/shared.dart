import 'dart:collection';
import 'dart:io';

///
Future<Map<String, Light>> loadData(File file) async {
  final lines = await file.readAsLines();

  final lightMap = <String, Light>{};
  for (final line in lines) {
    final parts = line.split('-');
    final id = parts[0];
    final connections = parts[1].split(',');

    // Make sure all of the lights exist first.
    for (final light in [id, ...connections]) {
      lightMap.putIfAbsent(light, () => Light(id: light));
    }

    // Now wire up the two way connections.
    for (final connection in connections) {
      lightMap[id]!.connections.add(lightMap[connection]!);
      lightMap[connection]!.connections.add(lightMap[id]!);
    }
  }

  return lightMap;
}

final class Light {
  final String id;
  final List<Light> connections = [];

  Light({required this.id});

  @override
  String toString() => 'Light $id';
}

/// Calculate the shortest distance from [start] to [end] in based on the lights
/// and connections represented in [lightMap].
int shortestDistance(Light start, Light end) {
  if (start == end) return 0;

  final queue = Queue<(Light, int)>()..add((start, 0));
  final visited = {start};

  while (queue.isNotEmpty) {
    final (current, distance) = queue.removeFirst();
    for (final neighbor in current.connections) {
      if (neighbor == end) {
        return distance + 1;
      }

      if (visited.add(neighbor)) {
        queue.add((neighbor, distance + 1));
      }
    }
  }

  throw StateError('Did not find path between {start} and {end}');
}
