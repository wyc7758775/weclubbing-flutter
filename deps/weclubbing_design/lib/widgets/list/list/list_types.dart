import 'package:flutter/rendering.dart';

/// 列表最后一个元的布局类型
enum DSListLastChildLayoutType {
  /// 无
  none,

  /// 将最后一个元素绘制在最大主轴Item之后，并且使用横轴大小为layout size
  /// 主要使用在宫格和瀑布流中，作为loadMore/noMore元素。
  fullCrossAxisExtent,

  /// 将最后一个元素绘制在trailing of viewport，并且使用横轴大小为layout size
  /// 主要使用在最后一个元素作为loadMore/noMore元素，并且列表元素没有充满整个viewport的时候
  /// 如果列表元素充满viewport，那么效果跟fullCrossAxisExtent一样
  foot,
}

/// 为最后一个元素创建特殊布局，作为loadMore/noMore元素。
typedef DSListLastChildLayoutTypeBuilder = DSListLastChildLayoutType Function(
  int index,
);

/// 追踪列表元素回收，可以在此回收一些内存，比如图片的内存缓存。
typedef DSListOnRecycle = void Function(List<int> garbages);

/// 追踪进入 Viewport 的列表元素的 index（即你看到的可视区域，并不包括缓存距离）
typedef DSListOnExposure = void Function(int firstIndex, int lastIndex);

/// 返回子元素的绘制距离
typedef DSListPaintExtentOf = double Function(RenderBox? child);
