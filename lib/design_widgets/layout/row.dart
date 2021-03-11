import 'package:flutter/material.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 行
class DSRow extends StatelessWidget {
  /// 初始化
  const DSRow({
    Key? key,
    this.justify = DSViewStylesJustifyContent.flexStart,
    this.align = DSViewStylesAlignItems.flexStart,
    this.styles,
    this.onPress,
    this.onLongPress,
    required this.children,
  }) : super(key: key);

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
        flexDirection: DSViewStylesFlexDirection.row,
        justifyContent: justify ?? DSViewStylesJustifyContent.flexStart,
        justifyContentSize: DSViewStylesJustifyContentSize.max,
        alignItems: align ?? DSViewStylesAlignItems.flexStart,
        // width: double.infinity,
      ).merge(styles);

  @override
  Widget build(BuildContext context) {
    if (onPress != null || onLongPress != null) {
      return DSTouchable(
        onPress: onPress,
        onLongPress: onLongPress,
        styles: _containerStyles,
        children: children,
      );
    }
    return DSView(
      styles: _containerStyles,
      children: children,
    );
  }
}
