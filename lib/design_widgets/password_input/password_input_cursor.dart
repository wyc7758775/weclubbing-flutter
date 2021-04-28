import 'package:flutter/material.dart';

/// 光标
class DSPasswordInputCursor {
  /// 构造
  const DSPasswordInputCursor({
    required this.color,
    this.width = 2.0,
    this.height,
    this.radius = Radius.zero,
    this.fadeInDuration = const Duration(milliseconds: 500),
    this.fadeOutDuration = const Duration(milliseconds: 250),
    this.fadeWaitForStartDuration = const Duration(milliseconds: 150),
    this.enabled = false,
  })  : assert(width >= 0.0),
        assert(height == null || height >= 0.0);

  /// 光标颜色
  final Color color;

  /// 光标宽度
  final double width;

  /// 光标高度
  final double? height;

  /// 光标圆角
  final Radius radius;

  /// 渐入动画时间
  final Duration fadeInDuration;

  /// 渐出动画时间
  final Duration fadeOutDuration;

  /// 渐入渐出等待重新开始动画时间
  final Duration fadeWaitForStartDuration;

  /// 是否开启
  final bool enabled;

  /// 禁用
  DSPasswordInputCursor.disabled()
      : width = 0.0,
        height = 0.0,
        radius = Radius.zero,
        color = Colors.black,
        fadeOutDuration = const Duration(milliseconds: 250),
        fadeInDuration = const Duration(milliseconds: 500),
        fadeWaitForStartDuration = const Duration(milliseconds: 150),
        enabled = false;

  /// 拷贝
  DSPasswordInputCursor copyWith({
    double? width,
    double? height,
    Radius? radius,
    Color? color,
    Duration? fadeOutDuration,
    Duration? fadeInDuration,
    Duration? fadeWaitForStartDuration,
    bool? enabled,
  }) =>
      DSPasswordInputCursor(
        width: width ?? this.width,
        height: height ?? this.height,
        radius: radius ?? this.radius,
        color: color ?? this.color,
        fadeOutDuration: fadeOutDuration ?? this.fadeOutDuration,
        fadeInDuration: fadeInDuration ?? this.fadeInDuration,
        fadeWaitForStartDuration:
            fadeWaitForStartDuration ?? this.fadeWaitForStartDuration,
        enabled: enabled ?? this.enabled,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DSPasswordInputCursor &&
          runtimeType == other.runtimeType &&
          width == other.width &&
          height == other.height &&
          radius == other.radius &&
          color == other.color &&
          fadeOutDuration == other.fadeOutDuration &&
          fadeInDuration == other.fadeInDuration &&
          fadeWaitForStartDuration == other.fadeWaitForStartDuration &&
          enabled == other.enabled;

  @override
  int get hashCode =>
      width.hashCode ^
      height.hashCode ^
      radius.hashCode ^
      color.hashCode ^
      fadeOutDuration.hashCode ^
      fadeInDuration.hashCode ^
      fadeWaitForStartDuration.hashCode ^
      enabled.hashCode;

  @override
  String toString() {
    return 'Cursor{width: $width, height: $height, radius: $radius, color: $color, fadeOutDuration: $fadeOutDuration, fadeInDuration: $fadeInDuration, fadeWaitForStartDuration: $fadeWaitForStartDuration, enabled: $enabled}';
  }
}

/// 画光标
abstract class DSPasswordInputCursorPainter {
  /// 画光标
  void drawCursor(
      Canvas canvas, Size size, Rect rect, DSPasswordInputCursor cursor);
}

/// 画光标混合
mixin DSPasswordInputCursorPainterMixin
    implements DSPasswordInputCursorPainter {
  /// 画光标
  @override
  void drawCursor(
      Canvas canvas, Size size, Rect rect, DSPasswordInputCursor cursor) {
    final Paint paint = Paint()
      ..style = PaintingStyle.fill
      ..isAntiAlias = true
      ..color = cursor.color
      ..strokeWidth = cursor.width;
    final double height = cursor.height ?? size.height / 3;
    final RRect rRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(rect.center.dx - cursor.width / 2,
            rect.center.dy - height / 2, cursor.width, height),
        cursor.radius);
    canvas.drawRRect(rRect, paint);
  }
}
