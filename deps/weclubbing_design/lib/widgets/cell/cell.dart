import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../divider/divider.dart';
import '../icon/icon.dart';
import '../text/text.dart';
import '../touchable/touchable.dart';

part 'cell_theme.dart';

/// 单元格大小属性
enum DSCellArrowDirection {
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
    this.small = false,
    this.border = true,
    this.center = false,
    this.multiLine = false,
    this.maxLines = 2,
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
    this.touchableThemeData,
    this.dividerThemeData,
  }) : super(key: key);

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

  /// 是否小单元格
  final bool small;

  /// 是否显示边框
  final bool border;

  /// 是否使内容垂直居中
  final bool center;

  /// 标题内容多行
  final bool multiLine;

  /// 标题内容多行行数
  final int maxLines;

  /// 箭头方向，可选值为 left right up down
  final DSCellArrowDirection? arrowDirection;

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

  /// 触摸主题
  final DSTouchableThemeData? touchableThemeData;

  /// 分割线主题
  final DSDividerThemeData? dividerThemeData;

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

  int get _maxLines => multiLine ? maxLines : 1;

  @override
  Widget build(BuildContext context) {
    final cellThemeData = DSCellTheme.of(context);
    final themeData = DSTheme.of(context);
    final buttonStyle = DSTouchable.styleFrom(
      primaryColor: cellThemeData.cellTextColor,
      hoverColor: cellThemeData.cellHighlightColor,
      focusColor: cellThemeData.cellHighlightColor,
      highlightColor: cellThemeData.cellHighlightColor,
      disabledColor: cellThemeData.cellHighlightColor,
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
    final _dividerThemeData = DSDividerThemeData(
      borderColor: cellThemeData.cellBorderColor,
    ).merge(dividerThemeData);
    final _touchableThemeData =
    DSTouchableThemeData(style: buttonStyle).merge(touchableThemeData);
    final _verticalPadding = (small
        ? cellThemeData.cellSmallVerticalPadding
        : cellThemeData.cellVerticalPadding) ??
        0;
    final _horizontalPadding = cellThemeData.cellHorizontalPadding ?? 0;
    return DSTouchableTheme(
      data: _touchableThemeData,
      child: DSDividerTheme.merge(
        data: _dividerThemeData,
        child: DSTouchable(
          onPress: onPress,
          onLongPress: onLongPress,
          focusNode: focusNode,
          autofocus: autofocus,
          clipBehavior: clipBehavior,
          child: Padding(
            padding: EdgeInsets.only(left: _horizontalPadding),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: padding ??
                      EdgeInsets.only(
                        top: _verticalPadding,
                        bottom: _verticalPadding,
                        right: _horizontalPadding,
                      ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          renderLeftIcon(cellThemeData),
                          renderTitle(themeData, cellThemeData),
                          if (hasTitle && hasValue)
                            SizedBox(
                                width: cellThemeData.cellTitleValueTextSpacer),
                          renderValue(themeData, cellThemeData),
                          renderRightIcon(cellThemeData),
                        ],
                      ),
                      if (!center) renderLabel(themeData, cellThemeData),
                    ],
                  ),
                ),
                if (border) const DSDivider(),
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
    final _size =
    small ? cellThemeData.cellSmallIconSize : cellThemeData.cellIconSize;
    return Padding(
      padding:
      EdgeInsets.only(right: cellThemeData.cellLeftIconPaddingRight ?? 0),
      child: leftIconWidget != null
          ? leftIconWidget!
          : DSIcon(
        icon: leftIcon,
        size: _size,
        color: cellThemeData.cellTextColor,
      ),
    );
  }

  /// 右侧方向图标
  IconData get arrowIconData {
    switch (arrowDirection!) {
      case DSCellArrowDirection.left:
        return DSIcons.arrowLeft;
      case DSCellArrowDirection.right:
        return DSIcons.arrow;
      case DSCellArrowDirection.up:
        return DSIcons.arrowUp;
      case DSCellArrowDirection.down:
        return DSIcons.arrowDown;
    }
  }

  /// 单元格左侧图标
  Widget renderRightIcon(DSCellThemeData cellThemeData) {
    if (!hasRight) {
      return const SizedBox();
    }
    final _size =
    small ? cellThemeData.cellSmallIconSize : cellThemeData.cellIconSize;
    late Widget _rightIcon;
    if (rightIconWidget != null) {
      _rightIcon = rightIconWidget!;
    } else if (rightIcon != null) {
      _rightIcon = DSIcon(
        icon: rightIcon,
        size: _size,
        color: cellThemeData.cellRightIconColor,
      );
    } else if (arrowDirection != null) {
      _rightIcon = DSIcon(
        icon: arrowIconData,
        size: _size,
        color: cellThemeData.cellRightIconColor,
      );
    }
    return Padding(
      padding:
      EdgeInsets.only(left: cellThemeData.cellRightIconPaddingLeft ?? 0),
      child: _rightIcon,
    );
  }

  /// 单元格左侧标题
  Widget renderTitle(DSThemeData themeData, DSCellThemeData cellThemeData) {
    if (!hasTitle) {
      return const SizedBox();
    }
    final _fontSize =
    small ? cellThemeData.cellSmallFontSize : cellThemeData.cellFontSize;
    final _titleTextStyle = (themeData.textThemeData.body ?? const TextStyle())
        .copyWith(color: cellThemeData.cellTextColor, fontSize: _fontSize)
        .merge(titleTextStyle);
    late Widget _title;
    if (titleWidget != null) {
      _title = titleWidget!;
    } else if (title != null) {
      _title = DSText(
        data: title,
        style: _titleTextStyle,
        maxLines: _maxLines,
        overflow: TextOverflow.ellipsis,
        softWrap: true,
      );
    }
    if (center) {
      _title = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [_title, renderLabel(themeData, cellThemeData)],
      );
    }
    return Expanded(child: _title);
  }

  /// 单元格右侧内容
  Widget renderValue(DSThemeData themeData, DSCellThemeData cellThemeData) {
    if (!hasValue) {
      return const SizedBox();
    }
    final _fontSize =
    small ? cellThemeData.cellSmallFontSize : cellThemeData.cellFontSize;
    final _valueTextStyle = (themeData.textThemeData.body ?? const TextStyle())
        .copyWith(color: cellThemeData.cellValueColor, fontSize: _fontSize)
        .merge(valueTextStyle);
    late Widget _value;
    if (valueWidget != null) {
      _value = valueWidget!;
    } else if (value != null) {
      _value = DSText(
        data: value,
        style: _valueTextStyle,
        textAlign: TextAlign.right,
        maxLines: _maxLines,
        overflow: TextOverflow.ellipsis,
        softWrap: true,
      );
    }
    return Expanded(
      flex: 2,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [_value],
      ),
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
    late Widget _label;
    if (labelWidget != null) {
      _label = labelWidget!;
    } else if (label != null) {
      _label = DSText(
        data: label,
        style: _labelTextStyle,
        softWrap: true,
      );
    }
    return Row(children: [Expanded(child: _label)]);
  }
}
