import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:test_du_an_2/res/colors/app.colors.dart';
import 'package:test_du_an_2/res/dimensions/app.dimensions.dart';
import 'package:test_du_an_2/res/typography/app.typography.dart';

class Resources {
  final AppColorsTheme colors;
  final AppDimensions dimensions;
  final AppTypography typography;

  Resources({
    required this.colors,
    required this.dimensions,
    required this.typography,
  });

  factory Resources.of(WidgetRef ref) {
    return Resources(
      colors: ref.watch(appColorsStateProvider),
      dimensions: ref.watch(appDimensionsProvider),
      typography: ref.watch(appTypographyProvider),
    );
  }
}
