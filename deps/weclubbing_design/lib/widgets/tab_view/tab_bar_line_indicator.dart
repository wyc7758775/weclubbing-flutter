// import 'package:flutter/material.dart';
//
// ///
// class DSTabBarLineIndicator extends Decoration {
//   ///
//   const DSTabBarLineIndicator({
//     this.indicatorWidth,
//     this.indicatorHeight = 2.0,
//     this.indicatorColor = Colors.transparent,
//     this.insets = EdgeInsets.zero,
//   });
//
//   ///
//   final double? indicatorWidth;
//
//   ///
//   final double indicatorHeight;
//
//   ///
//   final Color indicatorColor;
//
//   ///
//   final EdgeInsetsGeometry insets;
//
//   @override
//   Decoration? lerpFrom(Decoration? a, double t) {
//     if (a is DSTabBarLineIndicator) {
//       return DSTabBarLineIndicator(
//         insets: EdgeInsetsGeometry.lerp(a.insets, insets, t)!,
//       );
//     }
//     return super.lerpFrom(a, t);
//   }
//
//   @override
//   Decoration? lerpTo(Decoration? b, double t) {
//     if (b is DSTabBarLineIndicator) {
//       return DSTabBarLineIndicator(
//         insets: EdgeInsetsGeometry.lerp(insets, b.insets, t)!,
//       );
//     }
//     return super.lerpTo(b, t);
//   }
//
//   @override
//   _DSTabBarLineIndicatorPainter createBoxPainter([VoidCallback? onChanged]) {
//     return _DSTabBarLineIndicatorPainter(this, onChanged);
//   }
// }
//
// class _DSTabBarLineIndicatorPainter extends BoxPainter {
//   _DSTabBarLineIndicatorPainter(this.decoration, VoidCallback? onChanged)
//       : super(onChanged);
//
//   final DSTabBarLineIndicator decoration;
//
//   double? get indicatorWidth => decoration.indicatorWidth;
//   double get indicatorHeight => decoration.indicatorHeight;
//   Color get indicatorColor => decoration.indicatorColor;
//   EdgeInsetsGeometry get insets => decoration.insets;
//
//   Rect _indicatorRectFor(Rect rect, TextDirection textDirection) {
//     final Rect indicator = insets.resolve(textDirection).deflateRect(rect);
//     return Rect.fromLTWH(
//       indicator.left,
//       indicator.bottom - indicatorHeight,
//       indicatorWidth ?? indicator.width,
//       indicatorHeight,
//     );
//   }
//
//   @override
//   void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
//     assert(configuration.size != null);
//     final width = indicatorWidth ?? configuration.size!.width;
//     final height = indicatorHeight;
//     final Rect rect = Offset(
//           offset.dx + (configuration.size!.width - width) / 2,
//           configuration.size!.height - height,
//         ) &
//         Size(width, height);
//     final TextDirection textDirection = configuration.textDirection!;
//     final Rect indicator =
//         _indicatorRectFor(rect, textDirection).deflate(height / 2.0);
//     final Paint paint = Paint()..strokeCap = StrokeCap.square;
//     paint.strokeWidth = height;
//     paint.color = indicatorColor;
//     paint.style = PaintingStyle.stroke;
//     canvas.drawLine(indicator.bottomLeft, indicator.bottomRight, paint);
//   }
// }
