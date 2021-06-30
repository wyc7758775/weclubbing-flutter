import 'package:flutter/rendering.dart';

import 'list_types.dart';

/// 列表委托
class DSListDelegate {
  /// 构造
  const DSListDelegate({
    this.closeToTrailing = false,
    this.lastChildLayoutTypeBuilder,
    this.onExposure,
    this.onRecycle,
  });

  /// 当 reverse 设置为 true 的时候，布局会变成如下。
  /// 常用于聊天列表，新的会话会被插入 0 的位置。
  /// 但是当会话没有充满 viewport 的时候，下面的布局不是我们想要的。
  ///
  ///      trailing
  /// -----------------
  /// |               |
  /// |               |
  /// |     item2     |
  /// |     item1     |
  /// |     item0     |
  /// -----------------
  ///      leading
  ///
  /// 为了解决这个问题，你可以设置 closeToTrailing 为 true,。
  /// 当然如果 reverse 不为 ture，你设置这个属性依然会生效，
  /// 没满 viewport 的时候布局会紧靠 trailing，布局将变成如下
  ///
  ///      trailing
  /// -----------------
  /// |     item2     |
  /// |     item1     |
  /// |     item0     |
  /// |               |
  /// |               |
  /// -----------------
  ///      leading
  ///
  final bool closeToTrailing;

  /// 为最后一个元素创建特殊布局，作为loadMore/noMore元素。
  final DSListLastChildLayoutTypeBuilder? lastChildLayoutTypeBuilder;

  /// 曝光列表元素，即在列表可视区域内的元素（不包含缓冲区元素）
  final DSListOnExposure? onExposure;

  /// 曝光列表元素，即在列表可视区域外的元素（不包含缓冲区元素）
  /// 可以在此时回收一些内存，比如图片的内存缓存。
  final DSListOnRecycle? onRecycle;
}

/// 列表渲染混合
/// 如果 Sliver 都在 Viewport 之外，则返回[-1，-1]，否则什么都不返回
mixin DSListRenderObjectMixin on RenderSliverMultiBoxAdaptor {
  /// 曝光列表元素，即在列表可视区域内的元素
  void callExposure({
    DSListOnExposure? onExposure,
    // ExtentList and GridView can't use paintExtentOf
    DSListPaintExtentOf? paintExtendOf,
    // 主轴元素间距
    double mainAxisSpacing = 0,
  }) {
    // 无曝光回调时
    if (onExposure == null) {
      return;
    }
    // 无子元素或视窗未准备好时
    if (firstChild == null ||
        (constraints.precedingScrollExtent != 0.0 &&
            constraints.remainingPaintExtent == 0)) {
      return;
    }

    // 视窗第一个子元素下标
    int viewportFirstIndex = -1;
    // 视窗最后一个子元素下标
    int viewportLastIndex = -1;
    // 视窗第一个子元素
    RenderBox? viewportFirstChild = firstChild;
    // 查找视窗第一个子元素及其下标
    while (true) {
      /// 布局偏移
      final double layoutOffset = childScrollOffset(viewportFirstChild!)!;

      /// 尾随偏移
      final double trailingOffset = layoutOffset +
          (paintExtendOf != null
              ? paintExtendOf(viewportFirstChild)
              : paintExtentOf(viewportFirstChild));
      // 边界，在滚动偏移或视窗范围内时停止
      if (layoutOffset - (layoutOffset == 0 ? 0 : mainAxisSpacing) <=
              constraints.scrollOffset &&
          constraints.scrollOffset < trailingOffset) {
        viewportFirstIndex = indexOf(viewportFirstChild);
        break;
      }
      viewportFirstChild = childAfter(viewportFirstChild);
      // 边界，无元素时停止
      if (viewportFirstChild == null) {
        break;
      }
    }

    // 视窗最后一个子元素
    RenderBox? viewportLastChild = lastChild;
    // 查找视窗最后一个子元素及其下标
    while (true) {
      /// 布局偏移
      final double layoutOffset = childScrollOffset(viewportLastChild!)!;

      /// 尾随偏移
      final double trailingOffset = layoutOffset +
          (paintExtendOf != null
              ? paintExtendOf(viewportLastChild)
              : paintExtentOf(viewportLastChild));
      // 边界，在滚动偏移或视窗范围内时停止
      if (layoutOffset <
              constraints.scrollOffset + constraints.remainingPaintExtent &&
          trailingOffset >= constraints.scrollOffset) {
        viewportLastIndex = indexOf(viewportLastChild);
        break;
      }
      viewportLastChild = childBefore(viewportLastChild);
      // 边界，无元素时停止
      if (viewportLastChild == null) {
        break;
      }
    }

    // 曝光
    onExposure(viewportFirstIndex, viewportLastIndex);
  }

  /// 曝光列表元素，即在列表可视区域外的元素（不包含缓冲区元素）
  void callRecycle({
    DSListOnRecycle? onRecycle,
    // 列表第一个元素下标
    int? leading,
    // 列表最后一个元素下标
    int? trailing,
    // 列表可视范围内第一个元素下标
    int? firstIndex,
    // 列表可视范围内最后一个元素下标
    int? lastIndex,
  }) {
    // 无曝光回调时
    if (onRecycle == null) {
      return;
    }

    /// 已回收列表
    final List<int> reclaimed = <int>[];
    // 列表可视范围内第一个元素下标
    firstIndex ??= indexOf(firstChild!);
    // 列表可视范围内最后一个元素下标
    lastIndex ??= indexOf(lastChild!);
    // 曝光，列表第一个元素下标至列表可视范围内第一个元素下标
    for (int i = leading!; i > 0; i--) {
      reclaimed.add(firstIndex - i);
    }
    // 曝光，列表最后一个元素下标至列表可视范围内最后一个元素下标
    for (int i = 0; i < trailing!; i++) {
      reclaimed.add(lastIndex + i);
    }
    // 曝光
    if (reclaimed.isNotEmpty) {
      onRecycle.call(reclaimed);
    }
  }

  /// handle closeToTrailing at begin
  // ignore: avoid_positional_boolean_parameters
  void handleCloseToTrailingBegin(bool closeToTrailing) {
    _closeToTrailingDistance = null;
    // if (closeToTrailing) {
    //   RenderBox child = firstChild;
    //   SliverMultiBoxAdaptorParentData childParentData =
    //       child.parentData as SliverMultiBoxAdaptorParentData;
    //   if (childParentData.index == 0 && childParentData.layoutOffset != 0) {
    //     final double distance = childParentData.layoutOffset;
    //     while (child != null) {
    //       childParentData = child.parentData as SliverMultiBoxAdaptorParentData;
    //       childParentData.layoutOffset -= distance;
    //       child = childAfter(child);
    //     }
    //   }
    // }
  }

  /// handle closeToTrailing at end
  double handleCloseToTrailingEnd(
      // ignore: avoid_positional_boolean_parameters
      bool closeToTrailing, double endScrollOffset) {
    if (closeToTrailing && endScrollOffset < constraints.remainingPaintExtent) {
      // RenderBox child = firstChild;
      final double distance =
          constraints.remainingPaintExtent - endScrollOffset;
      _closeToTrailingDistance = distance;
      // while (child != null) {
      //   final SliverMultiBoxAdaptorParentData childParentData =
      //       child.parentData as SliverMultiBoxAdaptorParentData;
      //   childParentData.layoutOffset += distance;
      //   child = childAfter(child);
      // }
      return constraints.remainingPaintExtent;
    }
    return endScrollOffset;
  }

  ///
  double? _closeToTrailingDistance;

  ///
  double get closeToTrailingDistance => _closeToTrailingDistance ?? 0.0;

  ///
  bool get closeToTrailing => listDelegate.closeToTrailing;

  ///
  DSListDelegate get listDelegate;

  @override
  double? childScrollOffset(RenderObject child) {
    assert(child.parent == this);
    final SliverMultiBoxAdaptorParentData childParentData =
        child.parentData! as SliverMultiBoxAdaptorParentData;
    return childParentData.layoutOffset! + closeToTrailingDistance;
  }
}
