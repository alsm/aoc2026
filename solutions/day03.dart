import '../utils/index.dart';

class Day03 {
  final List<String> input = InputUtil(3).getLines();
  late final Grid petro = Grid(input, '#');

  int _squares((int, int) a, {bool rotated = false}) {
    final (ax, ay) = a;
    return petro.points.keys.count((b) {
      final (bx, by) = b;
      final dx = bx - ax, dy = by - ay;
      if (dx <= 0 || dy < 0 || (!rotated && dy != 0)) return false;
      return petro.points.containsKey((bx - dy, by + dx)) &&
          petro.points.containsKey((ax - dy, ay + dx));
    });
  }

  int part1() => petro.points.keys.map(_squares).sum;

  int part2() => petro.points.keys.map((p) => _squares(p, rotated: true)).sum;
}

void main() {
  var d = Day03();

  print(d.part1());
  print(d.part2());
}
