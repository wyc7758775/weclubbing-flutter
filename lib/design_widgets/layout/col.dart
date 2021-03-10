import 'package:flutter/material.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 行
class DSCol extends StatelessWidget {
  /// 初始化
  const DSCol({
    Key? key,
    this.flex = 1,
    this.justify = DSViewStylesJustifyContent.flexStart,
    this.align = DSViewStylesAlignItems.flexStart,
    this.styles,
    this.onPress,
    this.onLongPress,
    required this.children,
  }) : super(key: key);

  /// flex
  final int? flex;

  /// 主轴对齐方式
  final DSViewStylesJustifyContent? justify;

  /// 交叉轴对齐方式
  final DSViewStylesAlignItems? align;

  /// 样式
  final DSViewStyles? styles;

  /// 点击后回调
  final VoidCallback? onPress;

  /// 长按后回调
  final VoidCallback? onLongPress;

  /// 子元素
  final List<Widget> children;

  /// 样式
  DSViewStyles get _containerStyles => DSViewStyles(
        flex: flex ?? 1,
        flexDirection: DSViewStylesFlexDirection.column,
        justifyContent: justify ?? DSViewStylesJustifyContent.flexStart,
        alignItems: align ?? DSViewStylesAlignItems.flexStart,
      ).merge(styles);

  /// 样式
  DSViewStyles get _touchableStyles =>
      _containerStyles.copyWith(width: double.infinity);

  @override
  Widget build(BuildContext context) {
    if (onPress != null || onLongPress != null) {
      return DSView(
        styles: _containerStyles,
        children: [
          DSTouchable(
            onPress: onPress,
            onLongPress: onLongPress,
            styles: _touchableStyles,
            children: children,
          )
        ],
      );
    }
    return DSView(
      styles: _containerStyles,
      children: children,
    );
  }
}
