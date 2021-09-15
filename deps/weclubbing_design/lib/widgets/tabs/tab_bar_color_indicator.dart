part of 'tabs.dart';

/// 标签栏指示器-背景填充
class DSTabBarColorIndicator extends Decoration {
  /// 构造
  const DSTabBarColorIndicator({
    this.color = const Color(0xFF2E6DFF),
  });

  /// 背景颜色
  final Color color;

  @override
  _DSTabBarColorIndicatorColorPainter createBoxPainter(
      [VoidCallback? onChanged]) {
    return _DSTabBarColorIndicatorColorPainter(this, onChanged);
  }
}

class _DSTabBarColorIndicatorColorPainter extends BoxPainter {
  _DSTabBarColorIndicatorColorPainter(this.decoration, VoidCallback? onChanged)
      : super(onChanged);

  final DSTabBarColorIndicator decoration;

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    assert(configuration.size != null);
    final Rect rect = offset & configuration.size!;
    final Paint paint = Paint();
    paint.color = decoration.color;
    canvas.drawRect(rect, paint);
  }
}
