import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app.typography.g.dart';

@riverpod
AppTypography appTypography(Ref ref) {
  return AppTypography();
}

class AppTypography {
  final TextStyle headingLarge = const TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    height: 1.2,
  );

  final TextStyle buttonLabel = const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  final TextStyle textLink = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  final TextStyle bodyFeature = const TextStyle(
    fontSize: 16,
    height: 1.5,
  );
}
