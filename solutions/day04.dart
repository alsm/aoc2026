import '../utils/index.dart';

class Day04 {
  static const track = <String>['r', 'o', 'y', 'g', 'b', 'v'];
  final List<String> input = InputUtil(4).getLines();

  bool _fits(String s, int p) => 0
      .to(s.length)
      .where((i) => s[i] != '?')
      .groupListsBy((i) => i % p)
      .values
      .every((g) => g.map((i) => s[i]).toSet().length == 1);

  int _shortestPeriod(String s) =>
      1.to(s.length + 1).firstWhere((p) => _fits(s, p));

  int part1() => input.map(_shortestPeriod).sum;

  int part2() => _shortestPeriod(input.join(''));
}

void main() {
  var d = Day04();

  print(d.part1());
  print(d.part2());
}
