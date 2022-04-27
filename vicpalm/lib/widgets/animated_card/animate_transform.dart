import 'package:flutter/widgets.dart';

///
typedef AnimTransform = Transform Function(
  Widget item,
  double fraction,
  double curveFraction,
  double cardHeight,
  double cardWidth,
  double opacity,
  int cardCount,
  int index,
);

///
const AnimTransform defaultCommonTransform = _defaultCommonTransform;

///
Transform _defaultCommonTransform(
  Widget item,
  double fraction,
  double curveFraction,
  double cardHeight,
  double cardWidth,
  double opacity,
  int cardCount,
  int index,
) {
  /// 0 - 1
  double scale = (1 / cardCount) * index;
  double translationY = -5.0 * index;
  return Transform.translate(
    offset: const Offset(0, 10),
    child: Transform.scale(
      scale: scale,
      child: Opacity(
        child: item,
        opacity: opacity ?? fraction,
      ),
    ),
  );
}
