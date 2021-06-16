import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../icon/icon.dart';
import '../text/text.dart';
import '../touchable/touchable.dart';

part 'cell_theme.dart';

/// 单元格大小属性
enum CellSize {
  ///
  normal,

  ///
  large,
}

/// 单元格大小属性
enum CellArrowDirection {
  ///
  left,

  ///
  right,

  ///
  up,

  ///
  down,
}

/// 单元格
class DSCell extends StatelessWidget {
  /// 构造
  const DSCell({
    Key? key,
    this.size = CellSize.normal,
    this.title,
    this.titleWidget,
    this.value,
    this.valueWidget,
    this.label,
    this.labelWidget,
    this.leftIcon,
    this.leftIconWidget,
    this.rightIcon,
    this.rightIconWidget,
    this.border = true,
    this.center = false,
    this.arrowDirection,
    this.focusNode,
    this.autofocus = false,
    this.clipBehavior = Clip.none,
    this.shadowColor = Colors.transparent,
    this.elevation = 0,
    this.enabledMouseCursor = SystemMouseCursors.click,
    this.disabledMouseCursor = SystemMouseCursors.forbidden,
    this.visualDensity,
    this.tapTargetSize = MaterialTapTargetSize.shrinkWrap,
    this.animationDuration = DSThemeAnimationDuration,
    this.enableFeedback = true,
    this.splashFactory = DSTouchableHighlight.splashFactory,
    this.padding,
    this.onPress,
    this.onLongPress,
    this.titleTextStyle,
    this.valueTextStyle,
    this.labelTextStyle,
  }) : super(key: key);

  /// 单元格大小，可选值为 normal large
  final CellSize size;

  /// 左侧标题
  final String? title;

  /// 左侧标题组件
  final Widget? titleWidget;

  /// 右侧内容
  final String? value;

  /// 右侧内容组件
  final Widget? valueWidget;

  /// 标题下方的描述信息
  final String? label;

  /// 标题下方的描述信息组件
  final Widget? labelWidget;

  /// 左侧图标
  final IconData? leftIcon;

  /// 左侧图标组件
  final Widget? leftIconWidget;

  /// 右侧图标
  final IconData? rightIcon;

  /// 右侧图标组件
  final Widget? rightIconWidget;

  /// 是否显示边框
  final bool border;

  /// 是否使内容垂直居中
  final bool center;

  /// 箭头方向，可选值为 left right up down
  final CellArrowDirection? arrowDirection;

  /// 焦点
  final FocusNode? focusNode;

  /// 自动触发焦点
  final bool autofocus;

  /// 裁剪
  final Clip clipBehavior;

  /// 阴影颜色
  final Color shadowColor;

  /// 阴影
  final double elevation;

  /// 是否启用鼠标光标
  final MouseCursor enabledMouseCursor;

  /// 是否禁用鼠标光标
  final MouseCursor disabledMouseCursor;

  /// 视觉密度
  final VisualDensity? visualDensity;

  /// 点击目标尺寸
  final MaterialTapTargetSize tapTargetSize;

  /// 动画持续时间
  final Duration animationDuration;

  /// 启用反馈
  final bool enableFeedback;

  /// 飞溅效果
  final InteractiveInkFeatureFactory? splashFactory;

  /// 内边距
  final EdgeInsetsGeometry? padding;

  /// 点击回调
  final VoidCallback? onPress;

  /// 长按回调
  final VoidCallback? onLongPress;

  /// 左侧标题样式
  final TextStyle? titleTextStyle;

  /// 右侧内容样式
  final TextStyle? valueTextStyle;

  /// 标题下方的描述信息样式
  final TextStyle? labelTextStyle;

  /// 是否可点击
  bool get clickable => onPress != null || onLongPress != null;

  /// 是否含有左侧内容
  bool get hasLeft => leftIconWidget == null && leftIcon == null;

  /// 是否含有标题
  bool get hasTitle => titleWidget != null || title != null;

  /// 是否含有内容
  bool get hasValue => valueWidget != null || value != null;

  /// 是否含有右侧内容
  bool get hasRight =>
      rightIconWidget != null || rightIcon != null || arrowDirection != null;

  /// 是否含有描述内容
  bool get hasLabel => labelWidget != null || label != null;

  @override
  Widget build(BuildContext context) {
    final cellThemeData = DSCellTheme.of(context);
    final themeData = DSTheme.of(context);
    final buttonStyle = DSTouchable.styleFrom(
      primaryColor: cellThemeData.cellTextColor,
      hoverColor: cellThemeData.cellActiveColor,
      focusColor: cellThemeData.cellActiveColor,
      highlightColor: cellThemeData.cellActiveColor,
      disabledColor: cellThemeData.cellActiveColor,
      backgroundColor: cellThemeData.cellBackgroundColor,
      shadowColor: shadowColor,
      elevation: elevation,
      minimumSize: const Size(0, 0),
      enabledMouseCursor: enabledMouseCursor,
      disabledMouseCursor: disabledMouseCursor,
      visualDensity: visualDensity ?? VisualDensity.adaptivePlatformDensity,
      tapTargetSize: tapTargetSize,
      animationDuration: animationDuration,
      enableFeedback: enableFeedback,
      alignment: Alignment.center,
      splashFactory: splashFactory,
    );
    final _touchableThemeData =
        DSTouchableThemeData(style: buttonStyle); // .merge(touchableThemeData);
    return DSTouchableTheme(
      data: _touchableThemeData,
      child: DSTouchable(
        onPress: onPress,
        onLongPress: onLongPress,
        focusNode: focusNode,
        autofocus: autofocus,
        clipBehavior: clipBehavior,
        child: Padding(
          padding:
              EdgeInsets.only(left: cellThemeData.cellHorizontalPadding ?? 0),
          child: Container(
            padding: padding ??
                EdgeInsets.only(
                    top: cellThemeData.cellVerticalPadding ?? 0,
                    bottom: cellThemeData.cellVerticalPadding ?? 0,
                    right: cellThemeData.cellHorizontalPadding ?? 0),
            decoration: border
                ? ShapeDecoration(
                    shape: Border(
                      bottom: BorderSide(
                          color: cellThemeData.cellBorderColor ??
                              Colors.transparent),
                    ),
                  )
                : null,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    renderLeftIcon(cellThemeData),
                    Expanded(child: renderTitle(themeData, cellThemeData)),
                    Expanded(child: renderValue(themeData, cellThemeData)),
                    renderRightIcon(cellThemeData),
                  ],
                ),
                if (!center) renderLabel(themeData, cellThemeData),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 单元格左侧图标
  Widget renderLeftIcon(DSCellThemeData cellThemeData) {
    if (hasLeft) {
      return const SizedBox();
    }
    return Padding(
      padding: EdgeInsets.zero,
      child: leftIconWidget != null
          ? leftIconWidget!
          : DSIcon(
              leftIcon!,
              size: cellThemeData.cellIconSize,
              color: cellThemeData.cellTextColor,
            ),
    );
  }

  /// 右侧方向图标
  IconData get arrowIconData {
    switch (arrowDirection!) {
      case CellArrowDirection.left:
        return DSIcons.arrowLeft;
      case CellArrowDirection.right:
        return DSIcons.arrow;
      case CellArrowDirection.up:
        return DSIcons.arrowUp;
      case CellArrowDirection.down:
        return DSIcons.arrowDown;
    }
  }

  /// 单元格左侧图标
  Widget renderRightIcon(DSCellThemeData cellThemeData) {
    if (!hasRight) {
      return const SizedBox();
    }
    return Column(
      children: [
        if (rightIconWidget != null)
          rightIconWidget!
        else if (rightIcon != null)
          DSIcon(
            rightIcon!,
            size: cellThemeData.cellIconSize,
            color: cellThemeData.cellRightIconColor,
          )
        else if (arrowDirection != null)
          DSIcon(
            arrowIconData,
            size: cellThemeData.cellIconSize,
            color: cellThemeData.cellRightIconColor,
          )
      ],
    );
  }

  /// 单元格左侧标题
  Widget renderTitle(DSThemeData themeData, DSCellThemeData cellThemeData) {
    if (!hasTitle) {
      return const SizedBox();
    }
    final _titleTextStyle = (themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
            color: cellThemeData.cellTextColor,
            fontSize: cellThemeData.cellFontSize)
        .merge(titleTextStyle);
    late Widget _title;
    if (titleWidget != null) {
      _title = titleWidget!;
    } else if (title != null) {
      _title = DSText(data: title, style: _titleTextStyle);
    }
    if (center) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title,
          renderLabel(themeData, cellThemeData),
        ],
      );
    }
    return Row(
      children: [_title],
    );
  }

  /// 单元格右侧内容
  Widget renderValue(DSThemeData themeData, DSCellThemeData cellThemeData) {
    if (!hasValue) {
      return const SizedBox();
    }
    final _valueTextStyle = (themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
            color: cellThemeData.cellValueColor,
            fontSize: cellThemeData.cellFontSize)
        .merge(valueTextStyle);
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (valueWidget != null)
          valueWidget!
        else if (value != null)
          DSText(data: value, style: _valueTextStyle),
      ],
    );
  }

  /// 单元格描述信息
  Widget renderLabel(DSThemeData themeData, DSCellThemeData cellThemeData) {
    if (!hasLabel) {
      return const SizedBox();
    }
    final _labelTextStyle =
        (themeData.textThemeData.caption1 ?? const TextStyle())
            .copyWith(
                color: cellThemeData.cellLabelColor,
                fontSize: cellThemeData.cellLabelFontSize)
            .merge(labelTextStyle);
    return Row(
      children: [
        if (labelWidget != null)
          labelWidget!
        else if (label != null)
          DSText(data: label, style: _labelTextStyle),
      ],
    );
  }
}
