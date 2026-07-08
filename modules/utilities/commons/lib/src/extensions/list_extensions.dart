import 'dart:math';

extension ListExtension<T> on List<T> {
  T get randomElement => this[Random().nextInt(length)];

  List<T> replaceWhere(bool Function(T element) id, T newItem) {
    int index = indexWhere(id);
    removeAt(index);
    insert(index, newItem);
    return this;
  }

  /// Remove duplicate values using default equality (`==`)
  List<T> distinct() {
    return toSet().toList();
  }

  /// Remove duplicate objects based on a selector/key
  ///
  /// Example:
  /// users.distinctBy((e) => e.id)
  List<T> distinctBy<K>(K Function(T item) keySelector) {
    final seen = <K>{};

    return where((item) {
      final key = keySelector(item);
      return seen.add(key);
    }).toList();
  }
}

extension ListNullableExtension<T> on List<T>? {
  bool get isNullOrEmpty {
    if (this == null) {
      return true;
    } else {
      if (this!.isEmpty) {
        return true;
      } else {
        return false;
      }
    }
  }

  bool get isNotNullAndNotEmpty {
    return !isNullOrEmpty;
  }

  void sortAscBy<K extends Comparable<dynamic>>(K Function(T) keySelector) {
    this?.sort((T a, T b) {
      final K keyA = keySelector(a);
      final K keyB = keySelector(b);
      return keyA.compareTo(keyB);
    });
  }

  void sortDescBy<K extends Comparable<dynamic>>(K Function(T) keySelector) {
    this?.sort((T a, T b) {
      final K keyA = keySelector(a);
      final K keyB = keySelector(b);
      return keyB.compareTo(keyA);
    });
  }

  List<T> distinct() {
    return (this ?? []).toSet().toList();
  }

  List<T> distinctBy<K>(K Function(T item) keySelector) {
    final seen = <K>{};

    return (this ?? []).where((item) {
      final key = keySelector(item);
      return seen.add(key);
    }).toList();
  }
}
