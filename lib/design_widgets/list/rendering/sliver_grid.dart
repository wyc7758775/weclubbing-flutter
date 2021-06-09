import 'dart:math' as math;

import 'package:flutter/rendering.dart';

import '../list/list_library.dart';
import '../list/list_types.dart';

///
class DSRenderSliverGrid extends RenderSliverMultiBoxAdaptor
    with DSListRenderObjectMixin {
  /// 构造
  DSRenderSliverGrid({
    required RenderSliverBoxChildManager childManager,
    required SliverGridDelegate gridDelegate,
    required DSListDelegate listDelegate,
  })  : _gridDelegate = gridDelegate,
        _listDelegate = listDelegate,
        super(childManager: childManager);

  /// 设置父级数据
  @override
  void setupParentData(RenderObject child) {
    if (child.parentData is! SliverGridParentData) {
      child.parentData = SliverGridParentData();
    }
  }

  /// 网格委托
  SliverGridDelegate get gridDelegate => _gridDelegate;

  /// 网格委托
  SliverGridDelegate _gridDelegate;

  /// 网格委托
  set gridDelegate(SliverGridDelegate value) {
    if (_gridDelegate == value) {
      return;
    }
    if (value.runtimeType != _gridDelegate.runtimeType ||
        value.shouldRelayout(_gridDelegate)) {
      markNeedsLayout();
    }
    _gridDelegate = value;
  }

  /// 列表委托
  @override
  DSListDelegate get listDelegate => _listDelegate;

  /// 列表委托
  DSListDelegate _listDelegate;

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

  @override
  double childCrossAxisPosition(RenderBox child) {
    final SliverGridParentData childParentData =
        child.parentData! as SliverGridParentData;
    return childParentData.crossAxisOffset!;
  }

  @override
  void performLayout() {
    childManager.didStartLayout();
    childManager.setDidUnderflow(false);

    final double scrollOffset =
        constraints.scrollOffset + constraints.cacheOrigin;
    assert(scrollOffset >= 0.0);
    final double remainingExtent = constraints.remainingCacheExtent;
    assert(remainingExtent >= 0.0);
    final double targetEndScrollOffset = scrollOffset + remainingExtent;

    final SliverGridLayout layout = _gridDelegate.getLayout(constraints);

    final int firstIndex = layout.getMinChildIndexForScrollOffset(scrollOffset);
    final int? targetLastIndex = targetEndScrollOffset.isFinite
        ? layout.getMaxChildIndexForScrollOffset(targetEndScrollOffset)
        : null;

    if (firstChild != null) {
      final int oldFirstIndex = indexOf(firstChild!);
      final int oldLastIndex = indexOf(lastChild!);
      final int leadingGarbage =
          (firstIndex - oldFirstIndex).clamp(0, childCount);
      final int trailingGarbage = targetLastIndex == null
          ? 0
          : (oldLastIndex - targetLastIndex).clamp(0, childCount);
      collectGarbage(leadingGarbage, trailingGarbage);
      // zmt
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

    final SliverGridGeometry firstChildGridGeometry =
        layout.getGeometryForChildIndex(firstIndex);
    final double leadingScrollOffset = firstChildGridGeometry.scrollOffset;
    double trailingScrollOffset = firstChildGridGeometry.trailingScrollOffset;

    if (firstChild == null) {
      if (!addInitialChild(
          index: firstIndex,
          layoutOffset: firstChildGridGeometry.scrollOffset)) {
        // There are either no children, or we are past the end of all our children.
        final double max =
            layout.computeMaxScrollOffset(childManager.childCount);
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
      final SliverGridGeometry gridGeometry =
          layout.getGeometryForChildIndex(index);
      final RenderBox child = insertAndLayoutLeadingChild(
        gridGeometry.getBoxConstraints(constraints),
      )!;
      final SliverGridParentData childParentData =
          child.parentData! as SliverGridParentData;
      childParentData.layoutOffset = gridGeometry.scrollOffset;
      childParentData.crossAxisOffset = gridGeometry.crossAxisOffset;
      assert(childParentData.index == index);
      trailingChildWithLayout ??= child;
      trailingScrollOffset =
          math.max(trailingScrollOffset, gridGeometry.trailingScrollOffset);
    }

    if (trailingChildWithLayout == null) {
      firstChild!.layout(firstChildGridGeometry.getBoxConstraints(constraints));
      final SliverGridParentData childParentData =
          firstChild!.parentData! as SliverGridParentData;
      childParentData.layoutOffset = firstChildGridGeometry.scrollOffset;
      childParentData.crossAxisOffset = firstChildGridGeometry.crossAxisOffset;
      trailingChildWithLayout = firstChild;
    }

    for (int index = indexOf(trailingChildWithLayout!) + 1;
        targetLastIndex == null || index <= targetLastIndex;
        ++index) {
      final SliverGridGeometry gridGeometry =
          layout.getGeometryForChildIndex(index);
      final BoxConstraints childConstraints =
          gridGeometry.getBoxConstraints(constraints);
      RenderBox? child = childAfter(trailingChildWithLayout!);
      if (child == null || indexOf(child) != index) {
        child = insertAndLayoutChild(childConstraints,
            after: trailingChildWithLayout);
        if (child == null) {
          // We have run out of children.
          break;
        }
      } else {
        child.layout(childConstraints);
      }
      trailingChildWithLayout = child;
      final SliverGridParentData childParentData =
          child.parentData! as SliverGridParentData;
      childParentData.layoutOffset = gridGeometry.scrollOffset;
      childParentData.crossAxisOffset = gridGeometry.crossAxisOffset;
      assert(childParentData.index == index);
      trailingScrollOffset =
          math.max(trailingScrollOffset, gridGeometry.trailingScrollOffset);
    }

    final int lastIndex = indexOf(lastChild!);

    assert(debugAssertChildListIsNonEmptyAndContiguous());
    assert(indexOf(firstChild!) == firstIndex);
    assert(targetLastIndex == null || lastIndex <= targetLastIndex);

    double estimatedTotalExtent = childManager.estimateMaxScrollOffset(
      constraints,
      firstIndex: firstIndex,
      lastIndex: lastIndex,
      leadingScrollOffset: leadingScrollOffset,
      trailingScrollOffset: trailingScrollOffset,
    );

    // zmt
    final SliverGridParentData data =
        lastChild!.parentData! as SliverGridParentData;
    final DSListLastChildLayoutType lastChildLayoutType =
        listDelegate.lastChildLayoutTypeBuilder?.call(data.index!) ??
            DSListLastChildLayoutType.none;

    switch (lastChildLayoutType) {
      case DSListLastChildLayoutType.fullCrossAxisExtent:
      case DSListLastChildLayoutType.foot:
        data.crossAxisOffset = 0.0;
        //layout as normal constraints
        lastChild!.layout(constraints.asBoxConstraints(), parentUsesSize: true);
        final double size = paintExtentOf(lastChild!);
        trailingScrollOffset = data.index == 0
            ? size
            : layout
                .getGeometryForChildIndex(data.index! - 1)
                .trailingScrollOffset;
        if (lastChildLayoutType ==
                DSListLastChildLayoutType.fullCrossAxisExtent ||
            trailingScrollOffset + size >= constraints.remainingPaintExtent ||
            closeToTrailing) {
          data.layoutOffset = trailingScrollOffset;
        } else {
          data.layoutOffset = constraints.remainingPaintExtent - size;
        }
        trailingScrollOffset = data.layoutOffset! + size;
        estimatedTotalExtent = trailingScrollOffset;
        break;
      case DSListLastChildLayoutType.none:
        break;
    }

    final double result =
        handleCloseToTrailingEnd(closeToTrailing, trailingScrollOffset);
    if (result != trailingScrollOffset) {
      trailingScrollOffset = result;
      estimatedTotalExtent = result;
    }

    final double paintExtent = calculatePaintOffset(
      constraints,
      from: math.min(constraints.scrollOffset, leadingScrollOffset),
      to: trailingScrollOffset,
    );
    final double cacheExtent = calculateCacheOffset(
      constraints,
      from: leadingScrollOffset,
      to: trailingScrollOffset,
    );

    // zmt
    if (listDelegate.onExposure != null) {
      double mainAxisSpacing = 0.0;
      if (_gridDelegate is SliverGridDelegateWithFixedCrossAxisCount) {
        mainAxisSpacing =
            (_gridDelegate as SliverGridDelegateWithFixedCrossAxisCount)
                .mainAxisSpacing;
      } else if (_gridDelegate is SliverGridDelegateWithMaxCrossAxisExtent) {
        mainAxisSpacing =
            (_gridDelegate as SliverGridDelegateWithMaxCrossAxisExtent)
                .mainAxisSpacing;
      }
      callExposure(
          onExposure: listDelegate.onExposure,
          mainAxisSpacing: mainAxisSpacing,
          paintExtendOf: (RenderBox? child) {
            final SliverGridParentData childParentData =
                child!.parentData! as SliverGridParentData;
            final DSListLastChildLayoutType lastChildLayoutType = listDelegate
                    .lastChildLayoutTypeBuilder
                    ?.call(childParentData.index!) ??
                DSListLastChildLayoutType.none;
            if (lastChildLayoutType != DSListLastChildLayoutType.none) {
              return paintExtentOf(child);
            }

            final SliverGridGeometry gridGeometry =
                layout.getGeometryForChildIndex(childParentData.index!);
            return gridGeometry.trailingScrollOffset -
                childParentData.layoutOffset!;
          });
    }

    geometry = SliverGeometry(
      scrollExtent: estimatedTotalExtent,
      paintExtent: paintExtent,
      maxPaintExtent: estimatedTotalExtent,
      cacheExtent: cacheExtent,
      // Conservative to avoid complexity.
      hasVisualOverflow: true,
    );

    // We may have started the layout while scrolled to the end, which
    // would not expose a new child.
    if (estimatedTotalExtent == trailingScrollOffset) {
      childManager.setDidUnderflow(true);
    }
    childManager.didFinishLayout();
  }
}
