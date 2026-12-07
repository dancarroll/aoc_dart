import 'dart:collection';
import 'dart:io';

/// Loads data from a file containing a list of light ids, and the
/// other light ids connected to each light.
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

/// Represents a light in a grid.
final class Light {
  /// Id of the light.
  final String id;

  /// List of other lights directly connected to this light.
  final List<Light> connections = [];

  Light({required this.id});

  @override
  String toString() => 'Light $id';
}

/// Calculate the shortest distance from [start] to [end].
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

/// Calculate the shortest distances from [start]
Map<Light, int> shortestDistances(Light start) {
  final queue = Queue<(Light, int)>()..add((start, 0));
  final visited = {start: 0};

  while (queue.isNotEmpty) {
    final (current, distance) = queue.removeFirst();
    for (final neighbor in current.connections) {
      if (!visited.keys.contains(neighbor)) {
        visited[neighbor] = distance + 1;
        queue.add((neighbor, distance + 1));
      }
    }
  }

  return visited;
}
