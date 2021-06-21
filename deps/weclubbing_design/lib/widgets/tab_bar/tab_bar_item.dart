import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///
class DSTabBarItem extends Tab {
  /// 构造
  const DSTabBarItem({
    Key? key,
    String? text,
    this.textStyle,
    IconData? icon,
    this.iconWidget,
    this.badge,
    this.dot = false,
    Widget? child,
  })  : _text = text,
        _child = child,
        super(
          key: key,
          text: text,
          icon: iconWidget,
          child: child,
        );

  /// 文字
  final String? _text;

  /// 文字样式
  final TextStyle? textStyle;

  /// 图标组件
  final Widget? iconWidget;

  /// 徽标内容
  final String? badge;

  /// 徽标红点
  final bool dot;

  /// 自定义
  final Widget? _child;

  @override
  Widget build(BuildContext context) {
    if (_child != null) return _child!;
    if (dot || badge != null) {
      return const DSButton(
        text: '目前没徽标',
      );
    } else {
      return Container(
        width: 100,
        child: Column(
          children: [
            iconWidget ?? Container(),
            Text(
              _text ?? '',
              style: textStyle ?? TextStyle(fontSize: 15),
            ),
          ],
        ),
      );
    }
  }

  // /// 内容
  // List<Widget> renderContent() {
  //   if (_child != null) {
  //     return [_child!];
  //   }
  //   return [
  //     if (iconWidget != null)
  //       DSView(
  //         styles: _styles.getIconContainerStyles(),
  //         children: [iconWidget!],
  //       )
  //     else if (_icon != null)
  //       DSIcon(
  //         _icon!,
  //         size: _styles.activeTheme.tabBarItemIconSize,
  //         styles: _styles.getIconContainerStyles(),
  //       ),
  //     if (textWidget != null)
  //       textWidget!
  //     else if (_text != null)
  //       DSTextView(
  //         text: _text,
  //         styles: _styles.getTextStyles(),
  //       ),
  //   ];
  // }
}
