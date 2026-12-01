import '../utils/index.dart';

class Day01 {
  final List<MapEntry<String, int>> input =
      (InputUtil(1)
          .getLines()
          .fold(
            <String, int>{},
            (count, item) =>
                count..update(item, (v) => v + 1, ifAbsent: () => 1),
          )
          .entries
          .toList()
        ..sort((a, b) => b.value.compareTo(a.value)));

  int part1() {
    return input.take(3).fold(1, (total, v) => total * int.parse(v.key));
  }

  int part2() {
    return input.reversed
        .take(3)
        .fold(1, (total, v) => total * int.parse(v.key));
  }
}

void main() {
  var d = Day01();

  print(d.part1());
  print(d.part2());
}
