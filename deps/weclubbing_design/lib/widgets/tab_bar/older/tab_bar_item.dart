// import 'package:flutter/material.dart';
//
//
// ///
// class DSTabBarItem extends Tab {
//   /// 构造
//   const DSTabBarItem({
//     Key? key,
//     String? text,
//     this.textWidget,
//     IconData? icon,
//     this.iconWidget,
//     this.badge,
//     this.dot = false,
//     Widget? child,
//     this.theme,
//     this.styles,
//   })  : _text = text,
//         _icon = icon,
//         _child = child,
//         super(
//           key: key,
//           text: text,
//           icon: iconWidget,
//           child: child,
//         );
//
//   /// 文字
//   final String? _text;
//
//   /// 文字组件
//   final Widget? textWidget;
//
//   /// 图标
//   final IconData? _icon;
//
//   /// 图标组件
//   final Widget? iconWidget;
//
//   /// 徽标内容
//   final String? badge;
//
//   /// 徽标红点
//   final bool dot;
//
//   /// 自定义
//   final Widget? _child;
//
//   /// 自定义主题
//   final DSTabBarTheme? theme;
//
//   /// 自定义样式
//   final DSTabBarItemStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSTabBarItemStyles get _styles => styles ?? DSTabBarItemStyles(theme: theme);
//
//   @override
//   Widget build(BuildContext context) {
//     final content = DSView(
//       styles: _styles.getContainerStyles(),
//       children: renderContent(),
//     );
//     if (dot || badge != null) {
//       return DSBadge(
//         distance: DSBadgeDistance.absolute,
//         dot: dot,
//         content: badge,
//         styles: DSBadgeStyles(
//           contentStyles: DSViewStyles(
//             position: DSViewStylesPosition.absolute,
//             top: _styles.activeTheme.tabBarItemMarginBottom,
//           ),
//           dotStyles: DSViewStyles(
//             position: DSViewStylesPosition.absolute,
//             top: _styles.activeTheme.tabBarItemMarginBottom,
//           ),
//         ),
//         child: content,
//       );
//     }
//     return content;
//   }
//
//   /// 内容
//   List<Widget> renderContent() {
//     if (_child != null) {
//       return [_child!];
//     }
//     return [
//       if (iconWidget != null)
//         DSView(
//           styles: _styles.getIconContainerStyles(),
//           children: [iconWidget!],
//         )
//       else if (_icon != null)
//         DSIcon(
//           _icon!,
//           size: _styles.activeTheme.tabBarItemIconSize,
//           styles: _styles.getIconContainerStyles(),
//         ),
//       if (textWidget != null)
//         textWidget!
//       else if (_text != null)
//         DSTextView(
//           text: _text,
//           styles: _styles.getTextStyles(),
//         ),
//     ];
//   }
// }
