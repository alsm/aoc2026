class Grid {
  Grid(List<String> lines, String significant) {
    for (final (y, line) in lines.indexed) {
      for (final (x, char) in line.split('').indexed) {
        if (x > maxX) maxX = x;
        if (significant.contains(char)) {
          points[(x, y)] = char;
        }
      }
      maxY = y;
    }
  }

  final Map<(int, int), String> points = {};
  int maxX = 0;
  int maxY = 0;
}
