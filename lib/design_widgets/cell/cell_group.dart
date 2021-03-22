import 'package:flutter/material.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 单元格组
class DSCellGroup extends StatelessWidget {
  /// 构造
  const DSCellGroup({
    Key? key,
    this.title,
    this.titleWidget,
    this.border = true,
    this.theme,
    this.styles,
    this.children,
  }) : super(key: key);

  /// 分组标题
  final String? title;

  /// 分组标题组件
  final Widget? titleWidget;

  /// 是否显示外边框
  final bool border;

  /// 自定义主题
  final DSCellGroupTheme? theme;

  /// 自定义样式
  final DSCellGroupStyles? styles;

  /// 当前组件样式(Null Safety)
  DSCellGroupStyles get _styles => styles ?? DSCellGroupStyles(theme: theme);

  /// 默认插槽
  final List<Widget>? children;

  @override
  Widget build(BuildContext context) {
    if (children != null && children!.isNotEmpty) {
      final lastCellIndex = children!.lastIndexWhere((element) {
        return element.runtimeType.toString() == "DSCell";
      });
      final isInLast =
          lastCellIndex != -1 && (lastCellIndex + 1) == children!.length;
      if (isInLast && border && (children![lastCellIndex] as DSCell).border) {
        (children![lastCellIndex] as DSCell).border = false;
      }
    }
    return DSView(
      styles: _styles.getContainerStyles(),
      children: [
        if (titleWidget != null || title != null) renderTitle(),
        if (children != null && children!.isNotEmpty)
          DSView(
            styles: _styles.getContentStyles(border: border),
            children: children,
          ),
      ],
    );
  }

  /// 分组标题
  Widget renderTitle() {
    return DSRow(
      styles: _styles.getTitleContainerStyles(),
      children: [
        if (titleWidget != null)
          titleWidget!
        else
          DSTextView(
            type: DSTextViewType.t7,
            text: title,
            styles: _styles.getTitleStyles(),
          ),
      ],
    );
  }
}
