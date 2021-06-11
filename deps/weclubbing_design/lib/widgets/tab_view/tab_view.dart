import 'package:flutter/material.dart';

///标签页
class DSTabView extends StatelessWidget  {
  /// 控制器
  final TabController? controller;

  /// 指示器颜色
  final Color? indicatorColor;

  /// 指示器宽度
  final double? indicatorWidth;

  /// 指示器高度
  final double? indicatorHeight;

  /// 是否允许滚动
  final bool scroll;

  /// 是否显示为气泡
  final bool? bubble;

  /// 右侧组件
  final Widget? rightWidget;

  /// 指示器布局
  final TabBarIndicatorSize indicatorSize;

  /// 气泡圆角
  final double? indicatorBubbleRadius;

  /// 点击
  final ValueChanged<int>? onPress;

  /// 子集
  final List<Widget>? children;

  ///构造
  const DSTabView({
    Key? key,
    this.controller,
    this.indicatorColor,
    this.indicatorWidth,
    this.indicatorHeight,
    this.onPress,
    this.indicatorBubbleRadius,
    required this.children,
    TabBarIndicatorSize? indicatorSize,
    this.scroll = false,
    this.bubble,
    this.rightWidget,
  })  : indicatorSize = indicatorSize ?? TabBarIndicatorSize.label,
        super(key: key);

  @override
  Widget build(BuildContext context) {

    if(rightWidget!=null){
      return Column(
        children: [
          TabBar(
            tabs: children!,
            isScrollable: scroll,
            indicatorSize: indicatorSize,
            controller: controller,
            onTap: onPress,
          ),
          rightWidget!,
        ],
      );
    }else{
      return TabBar(
        tabs: children!,
        isScrollable: scroll,
        indicatorSize: indicatorSize,
        controller: controller,
        onTap: onPress,
      );
    }
  }

}
