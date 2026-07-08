import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PlatformLoadingIndicator extends StatelessWidget {
  const PlatformLoadingIndicator({super.key, this.color, this.size});

  final Color? color;
  final double? size;

  @override
  Widget build(BuildContext context) {
    if (Platform.isAndroid) {
      return Center(
        child: SizedBox(
          height: size,
          width: size,
          child: CircularProgressIndicator(
            color: color,
          ),
        ),
      );
    } else {
      return Center(
        child: SizedBox(
          height: size ?? 16,
          width: size ?? 16,
          child: CupertinoActivityIndicator(
            color: color,
            radius: size ?? 14,
          ),
        ),
      );
    }
  }
}
