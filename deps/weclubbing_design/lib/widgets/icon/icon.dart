// import 'package:flutter/material.dart';
//
//
//
// /// 图标
// class DSIcon extends StatelessWidget {
//   /// 初始化
//   const DSIcon(
//     this.icon, {
//     Key? key,
//     this.dot = false,
//     this.badge,
//     this.color,
//     this.size = 16,
//     this.semanticLabel,
//     this.textDirection = TextDirection.rtl,
//     this.onPress,
//     this.onLongPress,
//     this.styles,
//   }) : super(key: key);
//
//   /// icon 源数据
//   final IconData icon;
//
//   /// TODO 是否显示图标右上角小红点
//   final bool dot;
//
//   /// TODO 图标右上角徽标的内容
//   final String? badge;
//
//   /// 图标颜色
//   final Color? color;
//
//   /// 图标大小
//   final double? size;
//
//   /// 无障碍
//   final String? semanticLabel;
//
//   /// 方向
//   final TextDirection textDirection;
//
//   /// 点击回调
//   final VoidCallback? onPress;
//
//   /// 长按回调
//   final VoidCallback? onLongPress;
//
//   /// 自定义样式
//   final DSViewStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSViewStyles get _styles => DSViewStyles(
//         justifyContentSize: DSViewStylesJustifyContentSize.min,
//       ).merge(styles);
//
//   /// 构建渲染
//   @override
//   Widget build(BuildContext context) {
//     final iconElement = Icon(
//       icon,
//       size: size,
//       color: color,
//       semanticLabel: semanticLabel,
//       textDirection: textDirection,
//     );
//     if (onPress != null || onLongPress != null) {
//       return DSTouchable(
//         styles: _styles,
//         onPress: onPress,
//         onLongPress: onLongPress,
//         child: iconElement,
//       );
//     }
//     return DSView(styles: _styles, children: [iconElement]);
//   }
// }
