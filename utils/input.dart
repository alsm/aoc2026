import 'dart:io';

/// Automatically reads reads the contents of the input file for given `day`. \
class InputUtil {
  InputUtil(int day)
    : _inputAsString = _readInputDay(day),
      _inputAsList = _readInputDayAsList(day);

  InputUtil.fromMultiLineString(String input)
    : _inputAsString = input,
      _inputAsList = input.split('\n');

  final String _inputAsString;
  final List<String> _inputAsList;

  static String _createInputPath(int day) {
    final dayString = day.toString().padLeft(2, '0');
    return './input/day$dayString.txt';
  }

  static String _readInputDay(int day) {
    return _readInput(_createInputPath(day));
  }

  static String _readInput(String input) {
    return File(input).readAsStringSync();
  }

  static List<String> _readInputDayAsList(int day) {
    return _readInputAsList(_createInputPath(day));
  }

  static List<String> _readInputAsList(String input) {
    return File(input).readAsLinesSync();
  }

  /// Returns input as one String.
  String get asString => _inputAsString;

  /// Returns the input string as lines split on newline
  List<String> getLines() => _inputAsList;

  /// Splits the input String by given pattern.
  List<String> getBy(String pattern) {
    return _inputAsString.split(pattern);
  }
}
