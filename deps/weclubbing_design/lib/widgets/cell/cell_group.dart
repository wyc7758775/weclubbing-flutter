import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import '../../theme/theme.dart';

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

  bool get _hasChildren => children != null && children!.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final cellGroupThemeData = DSCellGroupTheme.of(context);
    final _border = Border(
      bottom: BorderSide(
        width: cellGroupThemeData.cellGroupBorderWidth!,
        color: cellGroupThemeData.cellGroupBorderColor!,
      ),
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (titleWidget != null || title != null)
          renderTitle(cellGroupThemeData),
        Container(
          decoration: BoxDecoration(
            color: cellGroupThemeData.cellGroupBackgroundColor,
            border: _border,
          ),
          child: _hasChildren
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: children!,
                )
              : const SizedBox(),
        ),
      ],
    );
  }

  /// 分组标题
  Widget renderTitle(DSCellGroupThemeData cellGroupThemeData) {
    final _titleTextStyle = TextStyle(
            color: cellGroupThemeData.cellGroupTitleColor,
            fontSize: cellGroupThemeData.cellGroupTitleFontSize)
        .merge(titleTextStyle)
        .adaptTextStyle;
    Widget child;
    if (titleWidget != null) {
      child = titleWidget!;
    } else {
      child = Text(title!, style: _titleTextStyle);
    }
    return Container(
      padding: padding ??
          EdgeInsets.symmetric(
            vertical: cellGroupThemeData.cellGroupTitleVerticalPadding!,
            horizontal: cellGroupThemeData.cellGroupTitleHorizontalPadding!,
          ),
      alignment: Alignment.centerLeft,
      child: child,
    );
  }
}
