import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../text/text.dart';

part 'cell_group_theme.dart';

/// 单元格组
class DSCellGroup extends StatelessWidget {
  /// 构造
  const DSCellGroup({
    Key? key,
    this.border = true,
    this.title,
    this.titleWidget,
    this.padding,
    this.titleTextStyle,
    this.children,
  }) : super(key: key);

  /// 是否显示外边框
  final bool border;

  /// 分组标题
  final String? title;

  /// 分组标题组件
  final Widget? titleWidget;

  /// 内边距
  final EdgeInsetsGeometry? padding;

  /// 标题文本样式
  final TextStyle? titleTextStyle;

  /// 子集
  final List<Widget>? children;

  @override
  Widget build(BuildContext context) {
    final cellGroupThemeData = DSCellGroupTheme.of(context);
    final themeData = DSTheme.of(context);
    return Column(
      children: [
        if (titleWidget != null || title != null)
          renderTitle(themeData, cellGroupThemeData),
        Container(
          color: border ? null : cellGroupThemeData.cellGroupBackgroundColor,
          decoration: border
              ? ShapeDecoration(
                  color: cellGroupThemeData.cellGroupBackgroundColor,
                  shape: Border(
                    top: BorderSide(
                        color: cellGroupThemeData.cellGroupBorderColor ??
                            Colors.transparent),
                    bottom: BorderSide(
                        color: cellGroupThemeData.cellGroupBorderColor ??
                            Colors.transparent),
                  ),
                )
              : null,
          child: children == null || children!.isEmpty
              ? const SizedBox()
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: children!,
                ),
        ),
      ],
    );
  }

  /// 分组标题
  Widget renderTitle(
      DSThemeData themeData, DSCellGroupThemeData cellGroupThemeData) {
    final _titleTextStyle = (themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
            color: cellGroupThemeData.cellGroupTitleColor,
            fontSize: cellGroupThemeData.cellGroupTitleFontSize)
        .merge(titleTextStyle);
    Widget child;
    if (titleWidget != null) {
      child = titleWidget!;
    } else {
      child = DSText(data: title, style: _titleTextStyle);
    }
    return Row(
      children: [
        Padding(
            padding: padding ??
                EdgeInsets.symmetric(
                    vertical:
                        cellGroupThemeData.cellGroupTitleVerticalPadding ?? 0,
                    horizontal:
                        cellGroupThemeData.cellGroupTitleHorizontalPadding ??
                            0),
            child: child)
      ],
    );
  }
}
