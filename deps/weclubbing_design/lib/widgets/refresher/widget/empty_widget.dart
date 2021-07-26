import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// 空视图
class DSRefresherEmptyWidget extends StatefulWidget {
  /// 子组件
  final Widget child;

  ///
  const DSRefresherEmptyWidget({Key? key, required this.child})
      : super(key: key);

  @override
  _DSRefresherEmptyWidgetState createState() {
    return _DSRefresherEmptyWidgetState();
  }
}

///
class _DSRefresherEmptyWidgetState extends State<DSRefresherEmptyWidget> {
  // 列表配置通知器
  late ValueNotifier<DSRefresherSliverConfig?> _notifier;

  @override
  void initState() {
    _notifier = ValueNotifier(null);
    super.initState();
  }

  @override
  void dispose() {
    _notifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _DSRefresherSliverEmpty(
      notifier: _notifier,
      child: widget.child,
    );
  }
}

/// 空视图Sliver组件
class _DSRefresherSliverEmpty extends SingleChildRenderObjectWidget {
  final ValueNotifier<DSRefresherSliverConfig?> notifier;

  const _DSRefresherSliverEmpty({
    Key? key,
    required Widget child,
    required this.notifier,
  }) : super(key: key, child: child);

  @override
  RenderObject createRenderObject(BuildContext context) {
    return _RenderSliverEmpty(
      notifier: notifier,
    );
  }
}

class _RenderSliverEmpty extends RenderSliverSingleBoxAdapter {
  final ValueNotifier<DSRefresherSliverConfig?> notifier;

  _RenderSliverEmpty({
    RenderBox? child,
    required this.notifier,
  }) {
    this.child = child;
  }

  @override
  void performLayout() {
    // 判断Sliver配置是否改变
    final DSRefresherSliverConfig sliverConfig = DSRefresherSliverConfig(
      remainingPaintExtent: constraints.remainingPaintExtent,
      crossAxisExtent: constraints.crossAxisExtent,
      axis: constraints.axis,
    );
    if (notifier.value != sliverConfig) {
      notifier.value = sliverConfig;
      child!.layout(
        constraints.asBoxConstraints(
          maxExtent: constraints.remainingPaintExtent,
        ),
        parentUsesSize: true,
      );
      geometry = SliverGeometry(
        paintExtent: constraints.remainingPaintExtent,
        maxPaintExtent: constraints.remainingPaintExtent,
        layoutExtent: constraints.remainingPaintExtent,
      );
    } else {
      final double remainingPaintExtent = notifier.value!.remainingPaintExtent;
      final double childExtent = remainingPaintExtent;
      final double paintedChildSize =
          calculatePaintOffset(constraints, from: 0.0, to: childExtent);
      final double cacheExtent =
          calculateCacheOffset(constraints, from: 0.0, to: childExtent);
      child!.layout(
        constraints.asBoxConstraints(
          maxExtent: remainingPaintExtent,
        ),
        parentUsesSize: true,
      );
      geometry = SliverGeometry(
        scrollExtent: childExtent,
        paintExtent: paintedChildSize,
        cacheExtent: cacheExtent,
        maxPaintExtent: remainingPaintExtent,
        layoutExtent: paintedChildSize,
        hitTestExtent: paintedChildSize,
        hasVisualOverflow: childExtent > constraints.remainingPaintExtent ||
            constraints.scrollOffset > 0.0,
      );
      setChildParentData(child!, constraints, geometry!);
    }
  }
}

/// 列表属性
class DSRefresherSliverConfig {
  ///
  final double remainingPaintExtent;

  ///
  final double crossAxisExtent;

  ///
  final Axis axis;

  ///
  DSRefresherSliverConfig(
      {required this.remainingPaintExtent,
      required this.crossAxisExtent,
      required this.axis});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DSRefresherSliverConfig &&
          runtimeType == other.runtimeType &&
          crossAxisExtent == other.crossAxisExtent &&
          axis == other.axis;

  @override
  int get hashCode => crossAxisExtent.hashCode ^ axis.hashCode;
}
