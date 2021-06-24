import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../divider/divider.dart';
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
    this.dividerThemeData,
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

  /// 分割线主题
  final DSDividerThemeData? dividerThemeData;

  /// 子集
  final List<Widget>? children;

  bool get _hasChildren => children != null && children!.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final cellGroupThemeData = DSCellGroupTheme.of(context);
    final themeData = DSTheme.of(context);
    final _dividerThemeData = DSDividerThemeData(
      borderColor: cellGroupThemeData.cellGroupBorderColor,
    ).merge(dividerThemeData);
    return DSDividerTheme.merge(
      data: _dividerThemeData,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (titleWidget != null || title != null)
            renderTitle(themeData, cellGroupThemeData),
          if (border) const DSDivider(),
          Container(
            color: cellGroupThemeData.cellGroupBackgroundColor,
            child: _hasChildren
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: children!,
                  )
                : const SizedBox(),
          ),
          if (border) const DSDivider(),
        ],
      ),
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
    return Container(
      padding: padding ??
          EdgeInsets.symmetric(
            vertical: cellGroupThemeData.cellGroupTitleVerticalPadding ?? 0,
            horizontal: cellGroupThemeData.cellGroupTitleHorizontalPadding ?? 0,
          ),
      alignment: Alignment.centerLeft,
      child: child,
    );
  }
}
