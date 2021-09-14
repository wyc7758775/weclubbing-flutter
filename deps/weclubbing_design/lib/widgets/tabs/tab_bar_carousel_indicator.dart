part of 'tabs.dart';

/// 标签栏指示器-轮播
class DSTabBarCarouselIndicator extends StatelessWidget {
  /// 构造
  const DSTabBarCarouselIndicator({
    this.controller,
    this.size = const Size(20, 5),
    this.unselectedColor,
    this.selectedColor,
    this.strokeCap = StrokeCap.round,
    this.indicatorPadding = const EdgeInsets.symmetric(horizontal: 5),
    this.tapEnable = false,
  });

  ///
  final TabController? controller;

  ///
  final Size size;

  ///
  final Color? unselectedColor;

  ///
  final Color? selectedColor;

  ///
  final StrokeCap strokeCap;

  ///
  final EdgeInsets indicatorPadding;

  ///
  final bool tapEnable;

  @override
  Widget build(BuildContext context) {
    final TabController? controller =
        this.controller ?? DefaultTabController.of(context);
    assert(() {
      if (controller == null) {
        throw FlutterError('No TabController for $runtimeType.\n'
            'When creating a $runtimeType, you must either provide an explicit '
            'TabController using the "controller" property, or you must ensure that there '
            'is a DefaultTabController above the $runtimeType.\n'
            'In this case, there was neither an explicit controller nor a default controller.');
      }
      return true;
    }());
    final DSTabBarThemeData tabBarTheme = DSTabBarTheme.of(context);
    final Color selectedColor =
        this.selectedColor ?? Theme.of(context).indicatorColor;
    final Color unselectedColor = this.unselectedColor ??
        tabBarTheme.unselectedLabelColor ??
        selectedColor.withOpacity(0.3);
    return IntrinsicWidth(
      child: IgnorePointer(
        ignoring: !tapEnable,
        child: _DSTabBarCarouselIndicatorTabBar(
          indicator: _DSTabBarCarouselIndicatorUnderlineTabIndicator(
            borderSide: BorderSide(
              width: size.height,
              color: selectedColor,
            ),
            strokeCap: strokeCap,
            insets: indicatorPadding.copyWith(left: 0, right: 0),
          ),
          controller: controller!,
          tabs: List<Widget>.filled(
            controller.length,
            CustomPaint(
              painter: _DSTabBarCarouselIndicatorUnSelectedIndicatorPainter(
                unselectedColor,
                strokeCap,
              ),
              size: size,
            ),
          ),
          size: size,
          indicatorPadding: indicatorPadding,
        ),
      ),
    );
  }
}

class _DSTabBarCarouselIndicatorTabBar extends DSTabBar
    implements PreferredSizeWidget {
  const _DSTabBarCarouselIndicatorTabBar({
    Key? key,
    required List<Widget> tabs,
    required TabController controller,
    EdgeInsetsGeometry indicatorPadding = EdgeInsets.zero,
    Decoration? indicator,
    DragStartBehavior dragStartBehavior = DragStartBehavior.start,
    // MouseCursor? mouseCursor,
    ScrollPhysics? physics,
    this.size,
  }) : super(
          key: key,
          tabs: tabs,
          controller: controller,
          isScrollable: false,
          indicatorPadding: indicatorPadding,
          indicator: indicator,
          labelPadding: indicatorPadding,
          indicatorSize: TabBarIndicatorSize.label,
          dragStartBehavior: dragStartBehavior,
          // mouseCursor: mouseCursor,
          physics: physics,
          foregroundIndicator: true,
        );
  final Size? size;

  @override
  Size get preferredSize => size ?? super.preferredSize;
}

class _DSTabBarCarouselIndicatorUnSelectedIndicatorPainter
    extends CustomPainter {
  const _DSTabBarCarouselIndicatorUnSelectedIndicatorPainter(
    this.color,
    this.strokeCap,
  );

  final Color color;
  final StrokeCap strokeCap;

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;
    canvas.drawLine(
      rect.bottomLeft,
      rect.bottomRight,
      Paint()
        ..color = color
        ..strokeCap = strokeCap
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.height,
    );
  }

  @override
  bool shouldRepaint(
      covariant _DSTabBarCarouselIndicatorUnSelectedIndicatorPainter
          oldDelegate) {
    return oldDelegate.color != color || oldDelegate.strokeCap != strokeCap;
  }
}

class _DSTabBarCarouselIndicatorUnderlineTabIndicator extends Decoration {
  const _DSTabBarCarouselIndicatorUnderlineTabIndicator({
    this.borderSide = const BorderSide(width: 2.0, color: Colors.white),
    this.insets = EdgeInsets.zero,
    this.strokeCap = StrokeCap.round,
  });

  final BorderSide borderSide;

  final EdgeInsetsGeometry insets;

  final StrokeCap strokeCap;

  @override
  Decoration? lerpFrom(Decoration? a, double t) {
    if (a is _DSTabBarCarouselIndicatorUnderlineTabIndicator) {
      return _DSTabBarCarouselIndicatorUnderlineTabIndicator(
        borderSide: BorderSide.lerp(a.borderSide, borderSide, t),
        insets: EdgeInsetsGeometry.lerp(a.insets, insets, t)!,
      );
    }
    return super.lerpFrom(a, t);
  }

  @override
  Decoration? lerpTo(Decoration? b, double t) {
    if (b is _DSTabBarCarouselIndicatorUnderlineTabIndicator) {
      return _DSTabBarCarouselIndicatorUnderlineTabIndicator(
        borderSide: BorderSide.lerp(borderSide, b.borderSide, t),
        insets: EdgeInsetsGeometry.lerp(insets, b.insets, t)!,
      );
    }
    return super.lerpTo(b, t);
  }

  @override
  _DSTabBarCarouselIndicatorUnderlinePainter createBoxPainter(
      [VoidCallback? onChanged]) {
    return _DSTabBarCarouselIndicatorUnderlinePainter(this, onChanged);
  }

  Rect _indicatorRectFor(Rect rect, TextDirection textDirection) {
    final Rect indicator = insets.resolve(textDirection).deflateRect(rect);
    return Rect.fromLTWH(
      indicator.left,
      indicator.top,
      indicator.width,
      borderSide.width,
    );
  }

  @override
  Path getClipPath(Rect rect, TextDirection textDirection) {
    return Path()..addRect(_indicatorRectFor(rect, textDirection));
  }
}

class _DSTabBarCarouselIndicatorUnderlinePainter extends BoxPainter {
  _DSTabBarCarouselIndicatorUnderlinePainter(
      this.decoration, VoidCallback? onChanged)
      : super(onChanged);

  final _DSTabBarCarouselIndicatorUnderlineTabIndicator decoration;

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    assert(configuration.size != null);
    final Rect rect = offset & configuration.size!;
    final TextDirection textDirection = configuration.textDirection!;
    final Rect indicator = decoration._indicatorRectFor(rect, textDirection);
    final Paint paint = decoration.borderSide.toPaint()
      ..strokeCap = decoration.strokeCap;
    canvas.drawLine(indicator.bottomLeft, indicator.bottomRight, paint);
  }
}
