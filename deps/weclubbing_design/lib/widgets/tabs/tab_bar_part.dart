part of 'tabs.dart';

const double _kTabHeight = 36.0;
const double _kTextAndIconTabHeight = 64.0;

class _TabStyle extends AnimatedWidget {
  const _TabStyle({
    Key? key,
    required Animation<double> animation,
    required this.selected,
    this.labelColor,
    this.labelStyle,
    this.unselectedLabelColor,
    this.unselectedLabelStyle,
    required this.child,
  }) : super(key: key, listenable: animation);

  final bool selected;
  final Color? labelColor;
  final TextStyle? labelStyle;
  final TextStyle? unselectedLabelStyle;
  final Color? unselectedLabelColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final DSThemeData themeData = DSTheme.of(context);
    final DSTabBarThemeData tabBarTheme = DSTabBarTheme.of(context);
    final Animation<double> animation = listenable as Animation<double>;

    final TextStyle defaultStyle = (labelStyle ??
            tabBarTheme.labelStyle ??
            themeData.textThemeData.title3 ??
            const TextStyle())
        .copyWith(inherit: true);
    final TextStyle defaultUnselectedStyle = (unselectedLabelStyle ??
            tabBarTheme.unselectedLabelStyle ??
            defaultStyle)
        .copyWith(inherit: true);
    final TextStyle textStyle = selected
        ? TextStyle.lerp(defaultStyle, defaultUnselectedStyle, animation.value)!
        : TextStyle.lerp(
            defaultUnselectedStyle, defaultStyle, animation.value)!;

    final Color selectedColor = labelColor ??
        tabBarTheme.labelColor ??
        themeData.colorSchemeData.primary;
    final Color unselectedColor = unselectedLabelColor ??
        tabBarTheme.unselectedLabelColor ??
        selectedColor.withAlpha(0xB2); // 70% alpha
    final Color? color = selected
        ? Color.lerp(selectedColor, unselectedColor, animation.value)
        : Color.lerp(unselectedColor, selectedColor, animation.value);
    final _textStyle =
        DSTextTheme.of(context).title3!.merge(textStyle).copyWith(color: color);

    return DefaultTextStyle(
      style: _textStyle,
      child: IconTheme.merge(
        data: IconThemeData(size: 24.0, color: color),
        child: child,
      ),
    );
  }
}

typedef _LayoutCallback = void Function(
    List<double> xOffsets, TextDirection textDirection, double width);

class _TabLabelBarRenderer extends RenderFlex {
  _TabLabelBarRenderer({
    List<RenderBox>? children,
    required Axis direction,
    required MainAxisSize mainAxisSize,
    required MainAxisAlignment mainAxisAlignment,
    required CrossAxisAlignment crossAxisAlignment,
    required TextDirection textDirection,
    required VerticalDirection verticalDirection,
    required this.onPerformLayout,
  }) : super(
          children: children,
          direction: direction,
          mainAxisSize: mainAxisSize,
          mainAxisAlignment: mainAxisAlignment,
          crossAxisAlignment: crossAxisAlignment,
          textDirection: textDirection,
          verticalDirection: verticalDirection,
        );

  _LayoutCallback? onPerformLayout;

  @override
  void performLayout() {
    super.performLayout();
    RenderBox? child = firstChild;
    final List<double> xOffsets = <double>[];
    while (child != null) {
      final FlexParentData childParentData =
          child.parentData! as FlexParentData;
      xOffsets.add(direction == Axis.horizontal
          ? childParentData.offset.dx
          : childParentData.offset.dy);
      assert(child.parentData == childParentData);
      child = childParentData.nextSibling;
    }
    assert(textDirection != null);
    if (direction == Axis.vertical) {
      xOffsets.add(size.height);
    } else {
      switch (textDirection!) {
        case TextDirection.rtl:
          xOffsets.insert(0, size.width);
          break;
        case TextDirection.ltr:
          xOffsets.add(size.width);
          break;
      }
    }

    onPerformLayout!(xOffsets, textDirection!,
        direction == Axis.horizontal ? size.width : size.height);
  }
}

class _TabLabelBar extends Flex {
  _TabLabelBar({
    Key? key,
    List<Widget> children = const <Widget>[],
    this.onPerformLayout,
    required Axis scrollDirection,
    MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
  }) : super(
            key: key,
            children: children,
            direction: scrollDirection,
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: mainAxisAlignment,
            crossAxisAlignment: scrollDirection == Axis.horizontal
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            verticalDirection: VerticalDirection.down);

  final _LayoutCallback? onPerformLayout;

  @override
  RenderFlex createRenderObject(BuildContext context) {
    return _TabLabelBarRenderer(
      direction: direction,
      mainAxisAlignment: mainAxisAlignment,
      mainAxisSize: mainAxisSize,
      crossAxisAlignment: crossAxisAlignment,
      textDirection: getEffectiveTextDirection(context)!,
      verticalDirection: verticalDirection,
      onPerformLayout: onPerformLayout,
    );
  }

  @override
  void updateRenderObject(
      BuildContext context, _TabLabelBarRenderer renderObject) {
    super.updateRenderObject(context, renderObject);
    renderObject.onPerformLayout = onPerformLayout;
  }
}

double _indexChangeProgress(TabController controller) {
  final double controllerValue = controller.animation!.value;
  final double previousIndex = controller.previousIndex.toDouble();
  final double currentIndex = controller.index.toDouble();

  if (!controller.indexIsChanging) {
    return (currentIndex - controllerValue).abs().clamp(0.0, 1.0);
  }

  return (controllerValue - currentIndex).abs() /
      (currentIndex - previousIndex).abs();
}

class _IndicatorPainter extends CustomPainter {
  _IndicatorPainter({
    required this.controller,
    required this.indicator,
    required this.indicatorSize,
    required this.tabKeys,
    _IndicatorPainter? old,
    this.scrollDirection,
    this.mainAxisAlignment,
  }) : super(repaint: controller.animation) {
    if (old != null) {
      saveTabOffsets(old._currentTabOffsets, old._currentTextDirection);
    }
  }

  final TabController controller;
  final Decoration indicator;
  final TabBarIndicatorSize? indicatorSize;
  final List<GlobalKey>? tabKeys;
  final Axis? scrollDirection;
  final MainAxisAlignment? mainAxisAlignment;

  List<double>? _currentTabOffsets;
  late TextDirection _currentTextDirection;
  Rect? _currentRect;
  BoxPainter? _painter;
  bool _needsPaint = false;

  void markNeedsPaint() {
    _needsPaint = true;
  }

  void dispose() {
    _painter?.dispose();
  }

  void saveTabOffsets(List<double>? tabOffsets, TextDirection textDirection) {
    _currentTabOffsets = tabOffsets;
    _currentTextDirection = textDirection;
  }

  // _currentTabOffsets[index] is the offset of the start edge of the tab at index, and
  // _currentTabOffsets[_currentTabOffsets.length] is the end edge of the last tab.
  int get maxTabIndex => _currentTabOffsets!.length - 2;

  double centerOf(int tabIndex) {
    assert(_currentTabOffsets != null);
    assert(_currentTabOffsets!.isNotEmpty);
    assert(tabIndex >= 0);
    assert(tabIndex <= maxTabIndex);
    return (_currentTabOffsets![tabIndex] + _currentTabOffsets![tabIndex + 1]) /
        2.0;
  }

  Rect indicatorRect(Size tabBarSize, int tabIndex) {
    assert(_currentTabOffsets != null);
    assert(_currentTabOffsets!.isNotEmpty);
    assert(tabIndex >= 0);
    assert(tabIndex <= maxTabIndex);
    late double tabLeft, tabRight;
    switch (_currentTextDirection) {
      case TextDirection.rtl:
        tabLeft = _currentTabOffsets![tabIndex + 1];
        tabRight = _currentTabOffsets![tabIndex];
        break;
      case TextDirection.ltr:
        tabLeft = _currentTabOffsets![tabIndex];
        tabRight = _currentTabOffsets![tabIndex + 1];
        break;
    }

    final double tabWidth = scrollDirection == Axis.horizontal
        ? tabKeys![tabIndex].currentContext!.size!.width
        : tabKeys![tabIndex].currentContext!.size!.height;

    switch (mainAxisAlignment) {
      case MainAxisAlignment.start:
        if (_currentTextDirection == TextDirection.ltr &&
            tabIndex == maxTabIndex) {
          tabRight = tabLeft + tabWidth;
        }
        break;
      case MainAxisAlignment.end:
        if (_currentTextDirection == TextDirection.rtl && tabIndex == 0) {
          tabRight = tabLeft + tabWidth;
        }
        break;
      case MainAxisAlignment.center:
        if ((_currentTextDirection == TextDirection.ltr &&
                tabIndex == maxTabIndex) ||
            (_currentTextDirection == TextDirection.rtl && tabIndex == 0)) {
          tabRight = tabLeft + tabWidth;
        }
        break;
      case MainAxisAlignment.spaceBetween:
      case MainAxisAlignment.spaceAround:
      case MainAxisAlignment.spaceEvenly:
        if (indicatorSize == TabBarIndicatorSize.label) {
          tabRight = tabLeft + tabWidth;
        } else {
          double delta = ((tabRight - tabLeft) - tabWidth) / 2.0;
          tabRight -= delta;

          switch (mainAxisAlignment) {
            case MainAxisAlignment.spaceBetween:
              if (tabIndex != 0 && _currentTextDirection == TextDirection.ltr) {
                if (tabIndex == maxTabIndex) {
                  final double preTabLeft = _currentTabOffsets![tabIndex - 1];
                  final double preTabWidth = scrollDirection == Axis.horizontal
                      ? tabKeys![tabIndex - 1].currentContext!.size!.width
                      : tabKeys![tabIndex - 1].currentContext!.size!.height;
                  delta = (tabLeft - preTabLeft - preTabWidth) / 2;
                }
                tabLeft -= delta;
              } else if (tabIndex != maxTabIndex &&
                  _currentTextDirection == TextDirection.rtl) {
                if (tabIndex == 0) {
                  final double preTabLeft = _currentTabOffsets![tabIndex + 2];
                  final double preTabWidth = scrollDirection == Axis.horizontal
                      ? tabKeys![tabIndex + 2].currentContext!.size!.width
                      : tabKeys![tabIndex + 2].currentContext!.size!.height;

                  delta = (tabLeft - preTabLeft - preTabWidth) / 2;
                }
                tabLeft -= delta;
              }
              break;
            case MainAxisAlignment.spaceAround:
              tabLeft -= delta;
              if ((tabIndex == maxTabIndex &&
                      _currentTextDirection == TextDirection.ltr) ||
                  (tabIndex == 0 &&
                      _currentTextDirection == TextDirection.rtl)) {
                tabRight += delta;
                tabLeft -= delta;
              }
              break;
            case MainAxisAlignment.spaceEvenly:
              tabLeft -= delta;

              break;
            default:
          }
        }
        break;
      default:
        final double delta = ((tabRight - tabLeft) - tabWidth) / 2.0;
        tabLeft += delta;
        tabRight -= delta;
    }

    return scrollDirection == Axis.horizontal
        ? Rect.fromLTWH(tabLeft, 0.0, tabRight - tabLeft, tabBarSize.height)
        : Rect.fromLTWH(0, tabLeft, tabBarSize.width, tabRight - tabLeft);
  }

  @override
  void paint(Canvas canvas, Size size) {
    _needsPaint = false;
    _painter ??= indicator.createBoxPainter(markNeedsPaint);

    if (controller.indexIsChanging) {
      // The user tapped on a tab, the tab controller's animation is running.
      final Rect targetRect = indicatorRect(size, controller.index);
      _currentRect = Rect.lerp(targetRect, _currentRect ?? targetRect,
          _indexChangeProgress(controller));
    } else {
      // The user is dragging the TabBarView's PageView left or right.
      final int currentIndex = controller.index;
      final Rect? previous =
          currentIndex > 0 ? indicatorRect(size, currentIndex - 1) : null;
      final Rect middle = indicatorRect(size, currentIndex);
      final Rect? next = currentIndex < maxTabIndex
          ? indicatorRect(size, currentIndex + 1)
          : null;
      final double index = controller.index.toDouble();
      final double value = controller.animation!.value;
      if (value == index - 1.0) {
        _currentRect = previous ?? middle;
      } else if (value == index + 1.0) {
        _currentRect = next ?? middle;
      } else if (value == index) {
        _currentRect = middle;
      } else if (value < index) {
        _currentRect = previous == null
            ? middle
            : Rect.lerp(middle, previous, index - value);
      } else {
        _currentRect =
            next == null ? middle : Rect.lerp(middle, next, value - index);
      }
    }
    assert(_currentRect != null);

    final ImageConfiguration configuration = ImageConfiguration(
      size: _currentRect!.size,
      textDirection: _currentTextDirection,
    );
    _painter!.paint(canvas, _currentRect!.topLeft, configuration);
  }

  static bool _tabOffsetsEqual(List<double>? a, List<double>? b) {
    // TODO(shihaohong): The following null check should be replaced when a fix
    // for https://github.com/flutter/flutter/issues/40014 is available.
    if (a == null || b == null || a.length != b.length) {
      return false;
    }
    for (int i = 0; i < a.length; i += 1) {
      if (a[i] != b[i]) {
        return false;
      }
    }
    return true;
  }

  @override
  bool shouldRepaint(_IndicatorPainter old) {
    return _needsPaint ||
        controller != old.controller ||
        indicator != old.indicator ||
        tabKeys!.length != old.tabKeys!.length ||
        (!_tabOffsetsEqual(_currentTabOffsets, old._currentTabOffsets)) ||
        _currentTextDirection != old._currentTextDirection ||
        mainAxisAlignment != old.mainAxisAlignment;
  }
}

class _ChangeAnimation extends Animation<double>
    with AnimationWithParentMixin<double> {
  _ChangeAnimation(this.controller);

  final TabController controller;

  @override
  Animation<double> get parent => controller.animation!;

  @override
  void removeStatusListener(AnimationStatusListener listener) {
    if (controller.animation != null) {
      super.removeStatusListener(listener);
    }
  }

  @override
  void removeListener(VoidCallback listener) {
    if (controller.animation != null) {
      super.removeListener(listener);
    }
  }

  @override
  double get value => _indexChangeProgress(controller);
}

class _DragAnimation extends Animation<double>
    with AnimationWithParentMixin<double> {
  _DragAnimation(this.controller, this.index);

  final TabController controller;
  final int index;

  @override
  Animation<double> get parent => controller.animation!;

  @override
  void removeStatusListener(AnimationStatusListener listener) {
    if (controller.animation != null) {
      super.removeStatusListener(listener);
    }
  }

  @override
  void removeListener(VoidCallback listener) {
    if (controller.animation != null) {
      super.removeListener(listener);
    }
  }

  @override
  double get value {
    assert(!controller.indexIsChanging);
    final double controllerMaxValue = (controller.length - 1).toDouble();
    final double controllerValue =
        controller.animation!.value.clamp(0.0, controllerMaxValue);
    return (controllerValue - index.toDouble()).abs().clamp(0.0, 1.0);
  }
}

class _TabBarScrollPosition extends ScrollPositionWithSingleContext {
  _TabBarScrollPosition({
    required ScrollPhysics physics,
    required ScrollContext context,
    ScrollPosition? oldPosition,
    this.tabBar,
  }) : super(
          physics: physics,
          context: context,
          initialPixels: null,
          oldPosition: oldPosition,
        );

  final _DSTabBarState? tabBar;

  bool? _initialViewportDimensionWasZero;

  @override
  bool applyContentDimensions(double minScrollExtent, double maxScrollExtent) {
    bool result = true;
    if (_initialViewportDimensionWasZero != true) {
      // If the viewport never had a non-zero dimension, we just want to jump
      // to the initial scroll position to avoid strange scrolling effects in
      // release mode: In release mode, the viewport temporarily may have a
      // dimension of zero before the actual dimension is calculated. In that
      // scenario, setting the actual dimension would cause a strange scroll
      // effect without this guard because the super call below would starts a
      // ballistic scroll activity.

      _initialViewportDimensionWasZero = viewportDimension != 0.0;
      correctPixels(tabBar!._initialScrollOffset(
          viewportDimension, minScrollExtent, maxScrollExtent));
      result = false;
    }
    return super.applyContentDimensions(minScrollExtent, maxScrollExtent) &&
        result;
  }
}

// This class, and TabBarScrollPosition, only exist to handle the case
// where a scrollable TabBar has a non-zero initialIndex.
class _TabBarScrollController extends ScrollController {
  _TabBarScrollController(this.tabBar);

  final _DSTabBarState tabBar;

  @override
  ScrollPosition createScrollPosition(ScrollPhysics physics,
      ScrollContext context, ScrollPosition? oldPosition) {
    return _TabBarScrollPosition(
      physics: physics,
      context: context,
      oldPosition: oldPosition,
      tabBar: tabBar,
    );
  }
}
