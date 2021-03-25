import 'package:flutter/material.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 宫格 Item
class DSGridItem extends StatelessWidget {
  /// 构造
  DSGridItem({
    Key? key,
    this.center = true,
    this.direction = DSGridItemDirection.vertical,
    this.text,
    this.textWidget,
    this.icon,
    this.iconSize,
    this.iconColor,
    this.iconWidget,
    this.dot = false,
    this.badge,
    this.onPress,
    this.onLongPress,
    this.theme,
    this.styles,
    this.child,
  }) : super(key: key);

  /// 是否将格子内容居中显示
  final bool center;

  /// 格子内容排列的方向
  final DSGridItemDirection direction;

  /// 文字
  final String? text;

  /// 文字组件
  final Widget? textWidget;

  /// 图标
  final IconData? icon;

  /// 图标大小
  final double? iconSize;

  /// 图标颜色
  final Color? iconColor;

  /// 图标组件
  final Widget? iconWidget;

  /// 是否显示图标右上角小红点
  final bool dot;

  /// 图标右上角徽标的内容
  final String? badge;

  /// 点击后回调
  final VoidCallback? onPress;

  /// 长按后回调
  final VoidCallback? onLongPress;

  /// 自定义主题
  final DSGridTheme? theme;

  /// 自定义样式
  final DSGridItemStyles? styles;

  /// 子项
  final Widget? child;

  /// 当前组件样式(Null Safety)
  DSGridItemStyles get _styles => styles ?? DSGridItemStyles(theme: theme);

  /// 是否显示边框
  bool hasBorder = false;

  /// 格子之间的间距
  double itemHeight = 0;

  /// 格子之间的间距
  double gutter = 0;

  @override
  Widget build(BuildContext context) {
    final touchable = onPress != null || onLongPress != null;
    final containerStyles = _styles.getContainerStyles(
      center: center,
      direction: direction,
      touchable: !touchable,
      hasBorder: hasBorder,
      gutter: gutter,
    );
    return DSCol(
      styles: containerStyles,
      children: touchable
          ? [
              LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                final touchableStyles = _styles.getTouchableStyles(
                  center: center,
                  direction: direction,
                  width: constraints.maxWidth,
                  height: itemHeight,
                  hasBorder: hasBorder,
                  gutter: gutter,
                );
                return DSTouchable(
                  activeOpacity: 1,
                  underlayColor: _styles.activeTheme.gridItemContentActiveColor,
                  onPress: onPress,
                  onLongPress: onLongPress,
                  styles: touchableStyles,
                  children: renderChildren(),
                );
              }),
            ]
          : renderChildren(),
    );
  }

  /// 子集
  List<Widget> renderChildren() {
    final value = child != null
        ? [child!]
        : [
            if (iconWidget != null || icon != null)
              if (iconWidget != null)
                DSView(
                  styles: _styles.getIconStyles(
                    direction: direction,
                  ),
                  children: [iconWidget!],
                )
              else
                DSIcon(icon!,
                    color: iconColor ?? _styles.activeTheme.gridItemTextColor,
                    size: iconSize ?? _styles.activeTheme.gridItemIconSize,
                    styles: _styles.getIconStyles(
                      direction: direction,
                    )),
            if (textWidget != null || text != null)
              if (textWidget != null)
                textWidget!
              else
                DSTextView(
                  text: text,
                  styles: _styles.getTextStyles(),
                ),
          ];

    if (badge != null || dot) {
      return [
        DSBadge(
          dot: dot,
          content: badge,
          child: DSView(
            styles: _styles.getBadgeContainerStyles(),
            children: value,
          ),
        ),
      ];
    }
    return value;
  }
}
