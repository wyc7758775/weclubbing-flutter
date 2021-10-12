part of 'loader.dart';

/// 用于列表占用全部高度
class _DSLoaderSliverWidget extends SingleChildRenderObjectWidget {
  /// 构造
  const _DSLoaderSliverWidget({Key? key, required Widget child})
      : super(key: key, child: child);

  @override
  RenderObject createRenderObject(BuildContext context) {
    return _RenderSliverEmpty();
  }
}

class _RenderSliverEmpty extends RenderSliverSingleBoxAdapter {
  _RenderSliverEmpty({RenderBox? child}) {
    this.child = child;
  }

  @override
  void performLayout() {
    final double remainingPaintExtent =
        max(350, constraints.remainingPaintExtent);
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
