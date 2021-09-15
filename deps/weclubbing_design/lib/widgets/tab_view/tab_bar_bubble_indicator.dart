// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
//
// ///
// class DSTabBarBubbleTabIndicator extends Decoration {
//   ///
//   const DSTabBarBubbleTabIndicator({
//     this.indicatorWidth,
//     this.indicatorHeight,
//     this.indicatorColor,
//     this.indicatorRadius,
//     this.insets = EdgeInsets.zero,
//   });
//
//   ///
//   final double? indicatorWidth;
//
//   ///
//   final double? indicatorHeight;
//
//   ///
//   final Color? indicatorColor;
//
//   ///
//   final double? indicatorRadius;
//
//   ///
//   final EdgeInsetsGeometry insets;
//
//   @override
//   Decoration? lerpFrom(Decoration? a, double t) {
//     if (a is DSTabBarBubbleTabIndicator) {
//       return DSTabBarBubbleTabIndicator(
//         insets: EdgeInsetsGeometry.lerp(a.insets, insets, t)!,
//       );
//     }
//     return super.lerpFrom(a, t);
//   }
//
//   @override
//   Decoration? lerpTo(Decoration? b, double t) {
//     if (b is DSTabBarBubbleTabIndicator) {
//       return DSTabBarBubbleTabIndicator(
//         insets: EdgeInsetsGeometry.lerp(insets, b.insets, t)!,
//       );
//     }
//     return super.lerpTo(b, t);
//   }
//
//   @override
//   _DSTabBarBubbleTabIndicatorPainter createBoxPainter(
//       [VoidCallback? onChanged]) {
//     return _DSTabBarBubbleTabIndicatorPainter(this, onChanged);
//   }
// }
//
// class _DSTabBarBubbleTabIndicatorPainter extends BoxPainter {
//   _DSTabBarBubbleTabIndicatorPainter(this.decoration, VoidCallback? onChanged)
//       : super(onChanged);
//
//   final DSTabBarBubbleTabIndicator decoration;
//
//   double? get indicatorWidth => decoration.indicatorWidth;
//   double? get indicatorHeight => decoration.indicatorHeight;
//   Color? get indicatorColor => decoration.indicatorColor;
//   double? get indicatorRadius => decoration.indicatorRadius;
//   EdgeInsetsGeometry get insets => decoration.insets;
//
//   Rect _indicatorRectFor(Rect rect, TextDirection textDirection) {
//     final Rect indicator = insets.resolve(textDirection).deflateRect(rect);
//     return Rect.fromLTWH(
//       indicator.left,
//       indicator.top,
//       indicator.width,
//       indicator.height,
//     );
//   }
//
//   @override
//   void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
//     assert(configuration.size != null);
//     final width = indicatorWidth ?? configuration.size!.width;
//     final height = indicatorHeight ?? configuration.size!.height;
//     final Rect rect = Offset(
//           offset.dx + (configuration.size!.width - width) / 2,
//           configuration.size!.height / 2 - height / 2,
//         ) &
//         Size(width, height);
//     final TextDirection textDirection = configuration.textDirection!;
//     final Rect indicator = _indicatorRectFor(rect, textDirection);
//     final Paint paint = Paint();
//     paint.color = indicatorColor ?? Colors.transparent;
//     paint.style = PaintingStyle.fill;
//     canvas.drawRRect(
//       RRect.fromRectAndRadius(
//         indicator,
//         Radius.circular(indicatorRadius ?? height / 2),
//       ),
//       paint,
//     );
//   }
// }
