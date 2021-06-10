// import 'package:flutter/material.dart';
//
//
//
// /// 行
// class DSCol extends StatelessWidget {
//   /// 初始化
//   const DSCol({
//     Key? key,
//     this.flex = 1,
//     this.justify = DSViewStylesJustifyContent.flexStart,
//     this.align = DSViewStylesAlignItems.flexStart,
//     this.onPress,
//     this.onLongPress,
//     this.styles,
//     this.touchableStyles,
//     required this.children,
//   }) : super(key: key);
//
//   /// flex
//   final int? flex;
//
//   /// 主轴对齐方式
//   final DSViewStylesJustifyContent? justify;
//
//   /// 交叉轴对齐方式
//   final DSViewStylesAlignItems? align;
//
//   /// 点击后回调
//   final VoidCallback? onPress;
//
//   /// 长按后回调
//   final VoidCallback? onLongPress;
//
//   /// 样式
//   final DSViewStyles? styles;
//
//   /// 样式
//   final DSViewStyles? touchableStyles;
//
//   /// 子元素
//   final List<Widget> children;
//
//   /// 样式
//   DSViewStyles get _commonStyles => DSViewStyles(
//         flex: flex ?? 1,
//         flexDirection: DSViewStylesFlexDirection.column,
//         justifyContent: justify ?? DSViewStylesJustifyContent.flexStart,
//         alignItems: align ?? DSViewStylesAlignItems.flexStart,
//       );
//
//   /// 样式
//   DSViewStyles get _containerStyles => _commonStyles.merge(styles);
//
//   /// 样式
//   DSViewStyles get _touchableStyles => _commonStyles.merge(touchableStyles);
//
//   @override
//   Widget build(BuildContext context) {
//     if (onPress != null || onLongPress != null) {
//       return DSView(
//         styles: _containerStyles,
//         children: [
//           DSTouchable(
//             onPress: onPress,
//             onLongPress: onLongPress,
//             styles: _touchableStyles,
//             children: children,
//           )
//         ],
//       );
//     }
//     return DSView(
//       styles: _containerStyles,
//       children: children,
//     );
//   }
// }
