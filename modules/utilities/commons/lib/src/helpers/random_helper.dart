import 'dart:math';

class RandomHelper {
  static final _random = Random();

  static double doubleValue({required int from, required int to}) =>
      _random.nextInt(to) + from.toDouble();

  static bool boolValue() => _random.nextBool();

  static T listValue<T>(List<T> list) => list[_random.nextInt(list.length)];

  static Duration backoffDelayJitter(int attempt, Duration retryDelay) {
    final base = retryDelay.inMilliseconds * (1 << (attempt - 1));
    final jitter = _random.nextInt(base ~/ 2);
    return Duration(milliseconds: base + jitter);
  }
}
