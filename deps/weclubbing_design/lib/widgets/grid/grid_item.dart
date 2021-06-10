// import 'package:flutter/material.dart';
//
//
//
// ///
// typedef DSGridItemRenderChild = Widget Function(
//     double itemWidth, double itemHeight);
//
// /// 宫格 Item
// class DSGridItem extends StatelessWidget {
//   /// 构造
//   DSGridItem({
//     Key? key,
//     this.center = true,
//     this.direction = DSGridItemDirection.vertical,
//     this.text,
//     this.textWidget,
//     this.icon,
//     this.iconSize,
//     this.iconColor,
//     this.iconWidget,
//     this.dot = false,
//     this.badge,
//     this.onPress,
//     this.onLongPress,
//     this.theme,
//     this.styles,
//     this.child,
//     this.renderChild,
//   }) : super(key: key);
//
//   /// 是否将格子内容居中显示
//   final bool center;
//
//   /// 格子内容排列的方向
//   final DSGridItemDirection direction;
//
//   /// 文字
//   final String? text;
//
//   /// 文字组件
//   final Widget? textWidget;
//
//   /// 图标
//   final IconData? icon;
//
//   /// 图标大小
//   final double? iconSize;
//
//   /// 图标颜色
//   final Color? iconColor;
//
//   /// 图标组件
//   final Widget? iconWidget;
//
//   /// 是否显示图标右上角小红点
//   final bool dot;
//
//   /// 图标右上角徽标的内容
//   final String? badge;
//
//   /// 点击后回调
//   final VoidCallback? onPress;
//
//   /// 长按后回调
//   final VoidCallback? onLongPress;
//
//   /// 自定义主题
//   final DSGridTheme? theme;
//
//   /// 自定义样式
//   final DSGridItemStyles? styles;
//
//   /// 子项
//   final Widget? child;
//
//   /// 子项
//   final DSGridItemRenderChild? renderChild;
//
//   /// 当前组件样式(Null Safety)
//   DSGridItemStyles get _styles => styles ?? DSGridItemStyles(theme: theme);
//
//   /// 自定义子项
//   bool get shouldRenderChild => child != null || renderChild != null;
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//         builder: (BuildContext context, BoxConstraints constraints) {
//       final touchable = onPress != null || onLongPress != null;
//       final containerStyles = _styles.getContainerStyles(
//         center: center,
//         direction: direction,
//         width: constraints.maxWidth,
//         height: constraints.maxHeight,
//         touchable: touchable,
//         shouldRenderChild: shouldRenderChild,
//       );
//       final _child = DSView(
//         styles: containerStyles,
//         children: renderChildren(constraints),
//       );
//       if (touchable) {
//         final touchableStyles = _styles.getTouchableStyles(
//           center: center,
//           width: constraints.maxWidth,
//           height: constraints.maxHeight,
//         );
//         return DSTouchable(
//           activeOpacity: 1,
//           underlayColor: _styles.activeTheme.gridItemContentActiveColor,
//           onPress: onPress,
//           onLongPress: onLongPress,
//           styles: touchableStyles,
//           child: _child,
//         );
//       }
//       return _child;
//     });
//   }
//
//   /// 子集
//   List<Widget> renderChildren(BoxConstraints constraints) {
//     final value = shouldRenderChild
//         ? [
//             if (child != null)
//               child!
//             else
//               renderChild!(constraints.maxWidth, constraints.maxHeight)
//           ]
//         : [
//             if (iconWidget != null || icon != null)
//               if (iconWidget != null)
//                 DSView(
//                   styles: _styles.getIconStyles(
//                     direction: direction,
//                   ),
//                   children: [iconWidget!],
//                 )
//               else
//                 DSIcon(
//                   icon!,
//                   color: iconColor ?? _styles.activeTheme.gridItemTextColor,
//                   size: iconSize ?? _styles.activeTheme.gridItemIconSize,
//                   styles: _styles.getIconStyles(
//                     direction: direction,
//                   ),
//                 ),
//             if (textWidget != null || text != null)
//               if (textWidget != null)
//                 textWidget!
//               else
//                 DSTextView(
//                   text: text,
//                   styles: _styles.getTextStyles(),
//                 ),
//           ];
//
//     if (badge != null || dot) {
//       return [
//         DSBadge(
//           dot: dot,
//           content: badge,
//           child: DSView(
//             styles: _styles.getBadgeContainerStyles(),
//             children: value,
//           ),
//         ),
//       ];
//     }
//     return value;
//   }
// }
