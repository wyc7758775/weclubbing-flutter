import 'package:flutter/material.dart';

import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/theme/theme_config.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 单元格组
class CellGroup extends GetView<ThemeController> {
  /// 构造
  const CellGroup({
    Key? key,
    this.title,
    this.titleWidget,
    this.border = true,
    this.containerStyles,
    this.titleContainerStyles,
    this.titleStyles,
    this.children,
  }) : super(key: key);

  /// 分组标题
  final String? title;

  /// 分组标题组件
  final Widget? titleWidget;

  /// 是否显示外边框
  final bool border;

  /// 分组外层样式
  final DSViewStyles? containerStyles;

  /// 分组标题外层样式
  final DSViewStyles? titleContainerStyles;

  /// 分组标题样式
  final DSTextViewStyles? titleStyles;

  /// 默认插槽
  final List<Widget>? children;

  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value!.customTheme.themeConfig;

  /// 边框样式
  DSViewStyles get _containerBorderStyles => DSViewStyles(
        borderColor: themeConfig.components.cellGroupBorderColor,
        borderTopWidth: themeConfig.base.borderWidthHairline,
        borderBottomWidth: themeConfig.base.borderWidthHairline,
      ).merge(containerStyles);

  /// 外层样式
  DSViewStyles get _containerStyles => DSViewStyles(
        backgroundColor: themeConfig.components.cellGroupBackgroundColor,
      ).merge(border ? _containerBorderStyles : null).merge(containerStyles);

  /// 外层标题样式
  DSViewStyles get _titleContainerStyles => DSViewStyles(
        paddingVertical: themeConfig.components.cellGroupTitleVerticalPadding,
        paddingHorizontal:
            themeConfig.components.cellGroupTitleHorizontalPadding,
      ).merge(titleContainerStyles);

  /// 标题样式
  DSTextViewStyles get _titleStyles => DSTextViewStyles(
        color: themeConfig.components.cellGroupTitleColor,
        fontSize: themeConfig.components.cellGroupTitleFontSize,
        // lineHeight: themeConfig.components.cellGroupTitleLineHeight,
      ).merge(titleStyles);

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
      children: [
        if (titleWidget != null || title != null) renderTitle(),
        if (children != null && children!.isNotEmpty)
          DSView(
            styles: _containerStyles,
            children: children,
          ),
      ],
    );
  }

  /// 分组标题
  Widget renderTitle() {
    return DSRow(
      styles: _titleContainerStyles,
      children: [
        if (titleWidget != null)
          titleWidget!
        else
          DSTextView(
            type: DSTextViewType.t7,
            text: title,
            styles: _titleStyles,
          ),
      ],
    );
  }
}
