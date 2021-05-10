import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';

import '../list/list_library.dart';
import '../list/list_types.dart';

///
abstract class DSRenderSliverFixedExtentBoxAdaptor
    extends RenderSliverMultiBoxAdaptor with DSListRenderObjectMixin {
  /// 构造
  DSRenderSliverFixedExtentBoxAdaptor({
    required RenderSliverBoxChildManager childManager,
    required DSListDelegate listDelegate,
  })   : _listDelegate = listDelegate,
        super(childManager: childManager);

  /// 列表委托
  DSListDelegate _listDelegate;

  /// 列表委托
  @override
  DSListDelegate get listDelegate => _listDelegate;

  /// 列表委托
  set listDelegate(DSListDelegate value) {
    if (_listDelegate == value) {
      return;
    }
    if (_listDelegate.closeToTrailing != value.closeToTrailing) {
      markNeedsLayout();
    }
    _listDelegate = value;
  }

  /// 列表项高度
  double get itemExtent;

  /// 根据 [itemExtent]，获取布局偏移
  @protected
  double indexToLayoutOffset(double itemExtent, int index) =>
      itemExtent * index;

  /// 根据滚动偏移量，返回可见元素的最小数量
  @protected
  int getMinChildIndexForScrollOffset(double scrollOffset, double itemExtent) {
    if (itemExtent > 0.0) {
      final double actual = scrollOffset / itemExtent;
      final int round = actual.round();
      if ((actual - round).abs() < precisionErrorTolerance) {
        return round;
      }
      return actual.floor();
    }
    return 0;
  }

  /// 根据滚动偏移量，返回可见元素的最大数量
  @protected
  int getMaxChildIndexForScrollOffset(double scrollOffset, double itemExtent) {
    if (itemExtent > 0.0) {
      final double actual = scrollOffset / itemExtent - 1;
      final int round = actual.round();
      if (_isWithinPrecisionErrorTolerance(actual, round)) {
        return math.max(0, round);
      }
      return math.max(0, actual.ceil());
    }
    return 0;
  }

  /// 预估最大滚动偏移
  @protected
  double estimateMaxScrollOffset(
    SliverConstraints constraints, {
    int? firstIndex,
    int? lastIndex,
    double? leadingScrollOffset,
    double? trailingScrollOffset,
  }) {
    return childManager.estimateMaxScrollOffset(
      constraints,
      firstIndex: firstIndex,
      lastIndex: lastIndex,
      leadingScrollOffset: leadingScrollOffset,
      trailingScrollOffset: trailingScrollOffset,
    );
  }

  /// 计算最大滚动偏移
  @protected
  double computeMaxScrollOffset(
      SliverConstraints constraints, double itemExtent) {
    return childManager.childCount * itemExtent;
  }

  /// 计算第一个元素下标
  int _calculateLeading(int firstIndex) {
    RenderBox? walker = firstChild;
    int leadingGarbage = 0;
    while (walker != null && indexOf(walker) < firstIndex) {
      leadingGarbage += 1;
      walker = childAfter(walker);
    }
    return leadingGarbage;
  }

  /// 计算最后一个元素下标
  int _calculateTrailing(int? targetLastIndex) {
    RenderBox? walker = lastChild;
    int trailingGarbage = 0;
    while (walker != null && indexOf(walker) > targetLastIndex!) {
      trailingGarbage += 1;
      walker = childBefore(walker);
    }
    return trailingGarbage;
  }

  /// 布局
  @override
  void performLayout() {
    childManager.didStartLayout();
    childManager.setDidUnderflow(false);

    final double itemExtent = this.itemExtent;

    final double scrollOffset =
        constraints.scrollOffset + constraints.cacheOrigin;
    assert(scrollOffset >= 0.0);
    final double remainingExtent = constraints.remainingCacheExtent;
    assert(remainingExtent >= 0.0);
    final double targetEndScrollOffset = scrollOffset + remainingExtent;

    final BoxConstraints childConstraints = constraints.asBoxConstraints(
      minExtent: itemExtent,
      maxExtent: itemExtent,
    );

    final int firstIndex =
        getMinChildIndexForScrollOffset(scrollOffset, itemExtent);
    final int? targetLastIndex = targetEndScrollOffset.isFinite
        ? getMaxChildIndexForScrollOffset(targetEndScrollOffset, itemExtent)
        : null;

    if (firstChild != null) {
      final int leadingGarbage = _calculateLeading(firstIndex);
      final int trailingGarbage =
          targetLastIndex != null ? _calculateTrailing(targetLastIndex) : 0;
      collectGarbage(leadingGarbage, trailingGarbage);
      //zmt
      callRecycle(
        onRecycle: listDelegate.onRecycle,
        leading: leadingGarbage,
        trailing: trailingGarbage,
        firstIndex: firstIndex,
        lastIndex: targetLastIndex,
      );
    } else {
      collectGarbage(0, 0);
    }

    if (firstChild == null) {
      if (!addInitialChild(
          index: firstIndex,
          layoutOffset: indexToLayoutOffset(itemExtent, firstIndex))) {
        // There are either no children, or we are past the end of all our children.
        final double max;
        if (firstIndex <= 0) {
          max = 0.0;
        } else {
          max = computeMaxScrollOffset(constraints, itemExtent);
        }
        geometry = SliverGeometry(
          scrollExtent: max,
          maxPaintExtent: max,
        );
        childManager.didFinishLayout();
        return;
      }
    }

    // zmt
    handleCloseToTrailingBegin(closeToTrailing);

    RenderBox? trailingChildWithLayout;

    for (int index = indexOf(firstChild!) - 1; index >= firstIndex; --index) {
      final RenderBox? child = insertAndLayoutLeadingChild(childConstraints);
      if (child == null) {
        // Items before the previously first child are no longer present.
        // Reset the scroll offset to offset all items prior and up to the
        // missing item. Let parent re-layout everything.
        geometry = SliverGeometry(scrollOffsetCorrection: index * itemExtent);
        return;
      }
      final SliverMultiBoxAdaptorParentData childParentData =
          child.parentData! as SliverMultiBoxAdaptorParentData;
      childParentData.layoutOffset = indexToLayoutOffset(itemExtent, index);
      assert(childParentData.index == index);
      trailingChildWithLayout ??= child;
    }

    if (trailingChildWithLayout == null) {
      firstChild!.layout(childConstraints);
      final SliverMultiBoxAdaptorParentData childParentData =
          firstChild!.parentData! as SliverMultiBoxAdaptorParentData;
      childParentData.layoutOffset =
          indexToLayoutOffset(itemExtent, firstIndex);
      trailingChildWithLayout = firstChild;
    }

    double estimatedMaxScrollOffset = double.infinity;
    for (int index = indexOf(trailingChildWithLayout!) + 1;
        targetLastIndex == null || index <= targetLastIndex;
        ++index) {
      RenderBox? child = childAfter(trailingChildWithLayout!);
      if (child == null || indexOf(child) != index) {
        child = insertAndLayoutChild(childConstraints,
            after: trailingChildWithLayout);
        if (child == null) {
          // We have run out of children.
          estimatedMaxScrollOffset = index * itemExtent;
          break;
        }
      } else {
        child.layout(childConstraints);
      }
      trailingChildWithLayout = child;
      final SliverMultiBoxAdaptorParentData childParentData =
          child.parentData! as SliverMultiBoxAdaptorParentData;
      assert(childParentData.index == index);
      childParentData.layoutOffset =
          indexToLayoutOffset(itemExtent, childParentData.index!);
    }

    final int lastIndex = indexOf(lastChild!);
    final double leadingScrollOffset =
        indexToLayoutOffset(itemExtent, firstIndex);
    double trailingScrollOffset =
        indexToLayoutOffset(itemExtent, lastIndex + 1);

    // zmt
    final double result =
        handleCloseToTrailingEnd(closeToTrailing, trailingScrollOffset);
    if (result != trailingScrollOffset) {
      trailingScrollOffset = result;
      estimatedMaxScrollOffset = result;
    }

    // zmt
    final bool lastChildIsFoot =
        (listDelegate.lastChildLayoutTypeBuilder?.call(indexOf(lastChild!)) ??
                DSListLastChildLayoutType.none) ==
            DSListLastChildLayoutType.foot;
    if (lastChildIsFoot) {
      // layout as normal constraints
      lastChild!.layout(constraints.asBoxConstraints(), parentUsesSize: true);
      final double paintExtend = paintExtentOf(lastChild!);
      trailingScrollOffset = childScrollOffset(lastChild!)! + paintExtend;
      if (trailingScrollOffset < constraints.remainingPaintExtent) {
        final SliverMultiBoxAdaptorParentData childParentData =
            lastChild!.parentData! as SliverMultiBoxAdaptorParentData;
        childParentData.layoutOffset =
            constraints.remainingPaintExtent - paintExtend;
        trailingScrollOffset = constraints.remainingPaintExtent;
      }
      estimatedMaxScrollOffset = trailingScrollOffset;
    }

    assert(firstIndex == 0 ||
        childScrollOffset(firstChild!)! - scrollOffset <=
            precisionErrorTolerance);
    assert(debugAssertChildListIsNonEmptyAndContiguous());
    assert(indexOf(firstChild!) == firstIndex);
    assert(targetLastIndex == null || lastIndex <= targetLastIndex);

    estimatedMaxScrollOffset = math.min(
      estimatedMaxScrollOffset,
      estimateMaxScrollOffset(
        constraints,
        firstIndex: firstIndex,
        lastIndex: lastIndex,
        leadingScrollOffset: leadingScrollOffset,
        trailingScrollOffset: trailingScrollOffset,
      ),
    );

    final double paintExtent = calculatePaintOffset(
      constraints,
      from: leadingScrollOffset,
      to: trailingScrollOffset,
    );

    final double cacheExtent = calculateCacheOffset(
      constraints,
      from: leadingScrollOffset,
      to: trailingScrollOffset,
    );

    final double targetEndScrollOffsetForPaint =
        constraints.scrollOffset + constraints.remainingPaintExtent;
    final int? targetLastIndexForPaint = targetEndScrollOffsetForPaint.isFinite
        ? getMaxChildIndexForScrollOffset(
            targetEndScrollOffsetForPaint, itemExtent)
        : null;

    // zmt
    callExposure(
        onExposure: listDelegate.onExposure,
        paintExtendOf: (RenderBox? child) {
          final DSListLastChildLayoutType lastChildLayoutType =
              listDelegate.lastChildLayoutTypeBuilder?.call(indexOf(child!)) ??
                  DSListLastChildLayoutType.none;
          if (lastChildLayoutType != DSListLastChildLayoutType.none) {
            return paintExtentOf(child!);
          }
          return itemExtent;
        });

    geometry = SliverGeometry(
      scrollExtent: estimatedMaxScrollOffset,
      paintExtent: paintExtent,
      cacheExtent: cacheExtent,
      maxPaintExtent: estimatedMaxScrollOffset,
      // Conservative to avoid flickering away the clip during scroll.
      hasVisualOverflow: (targetLastIndexForPaint != null &&
              lastIndex >= targetLastIndexForPaint) ||
          constraints.scrollOffset > 0.0,
    );

    // We may have started the layout while scrolled to the end, which would not
    // expose a new child.
    if (estimatedMaxScrollOffset == trailingScrollOffset) {
      childManager.setDidUnderflow(true);
    }
    childManager.didFinishLayout();
  }
}

///
class DSRenderSliverFixedExtentList
    extends DSRenderSliverFixedExtentBoxAdaptor {
  /// 构造
  DSRenderSliverFixedExtentList({
    required double itemExtent,
    required RenderSliverBoxChildManager childManager,
    required DSListDelegate listDelegate,
  })   : _itemExtent = itemExtent,
        super(
          childManager: childManager,
          listDelegate: listDelegate,
        );

  /// 列表项高度
  @override
  double get itemExtent => _itemExtent;
  double _itemExtent;

  /// 列表项高度
  set itemExtent(double value) {
    if (_itemExtent == value) {
      return;
    }
    _itemExtent = value;
    markNeedsLayout();
  }
}

/// 在精度误差容限之内
bool _isWithinPrecisionErrorTolerance(double actual, int round) {
  return (actual - round).abs() < precisionErrorTolerance;
}
