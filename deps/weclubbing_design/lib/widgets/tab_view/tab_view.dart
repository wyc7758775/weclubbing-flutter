import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

///标签页
class DSTabView extends StatelessWidget {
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
  final Icon? rightIcon;

  /// 右侧文本
  final String? rightText;

  /// 右侧文本
  final Color? rightColor;

  /// 右侧箭头
  final bool? enableRightArrows;

  /// 指示器布局
  final TabBarIndicatorSize indicatorSize;

  /// 气泡圆角
  final double? indicatorBubbleRadius;

  /// 点击
  final ValueChanged<int>? onPress;

  /// 点击右侧图标
  final Function? rightOnPress;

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
    this.rightIcon,
    this.rightText,
    this.rightColor,
    this.enableRightArrows = false,
    this.rightOnPress,
  })  : indicatorSize = indicatorSize ?? TabBarIndicatorSize.label,
        super(key: key);

  @override
  Widget build(BuildContext context) {
    if (enableRightArrows == true) {
      return Stack(
        alignment: AlignmentDirectional.centerEnd,
        children: [
          TabBar(
            tabs: children!,
            isScrollable: true,
            indicatorSize: indicatorSize,
            controller: controller,
            onTap: onPress,
          ),
          DSTouchable(
            onTap: null,
            child: Container(
              height: 40,
              width: 40,
              color: Colors.white,
              child: const Icon(Icons.keyboard_arrow_down),
            ),
          ),
        ],
      );
    }
    if (rightIcon != null || rightText != null) {
      return Stack(
        alignment: AlignmentDirectional.centerEnd,
        children: [
          TabBar(
            tabs: children!,
            isScrollable: true,
            indicatorSize: indicatorSize,
            controller: controller,
            onTap: onPress,
          ),
          Container(
            height: 40,
            width: 70,
            color: rightColor ?? Colors.white,
            child: DSTouchable(
              onTap: () {
                print('aa');
              },
              child: Row(
                children: <Widget>[
                  rightIcon ?? const Icon(Icons.view_list),
                  Container(
                    width: 5,
                  ),
                  if (rightText == null) const Text('更多') else Text(rightText!),
                ],
              ),
            ),
          ),
        ],
      );
    } else {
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
