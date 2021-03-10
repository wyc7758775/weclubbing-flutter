import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/layout/layout_item.dart';

class Layout extends StatelessWidget {
  /// 初始化
  const Layout({
    Key? key,
    this.styles,
    this.gutter = 0,
    required this.children,
  }) : super(key: key);

  /// 样式
  final DSViewStyles? styles;

  final double gutter;

  /// 子元素
  final List<LayoutItem> children;

  DSViewStyles get _containerStyles => DSViewStyles(
        flexDirection: DSViewStylesFlexDirection.row,
        // TODO 对齐方式
        width: double.infinity,
        margin: gutter,
      ).merge(styles);

  @override
  Widget build(BuildContext context) {
    // TODO ansert
    return DSView(
      styles: _containerStyles,
      children: children,
    );
  }
}
