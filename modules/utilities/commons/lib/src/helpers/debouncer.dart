import 'dart:async';
import 'package:flutter/material.dart';

class Debouncer {
  static Timer? _timer;

  static void run({required VoidCallback callback, Duration? duration}) {
    if (_timer?.isActive ?? false) {
      _timer?.cancel();
    }
    _timer = Timer(duration ?? const Duration(milliseconds: 500), callback);
  }
}
