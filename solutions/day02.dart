import 'package:more/tuple.dart';

import '../utils/index.dart';

class Day02 {
  static const track = <String>['r', 'o', 'y', 'g', 'b', 'v'];

  final List<String> input = (InputUtil(2).asString.trim().split(""));

  int _calc(Iterable<String> x) {
    return ['r', ...x]
        .map(track.indexOf)
        .pairwise()
        .map((p) => (p.$2 - p.$1 - 1) % track.length + 1)
        .sum;
  }

  int part1() => _calc(input);

  int part2() {
    var counts = input.toMultiset();
    return _calc(
      [
        'r',
        ...track.skip(1).toList().reversed,
      ].expand((c) => List.filled(counts[c], c)),
    );
  }
}

void main() {
  var d = Day02();

  print(d.part1());
  print(d.part2());
}
