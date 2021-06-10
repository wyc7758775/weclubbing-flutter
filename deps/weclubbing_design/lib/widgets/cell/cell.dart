// import 'package:flutter/material.dart';
//
//
//
// /// 单元格
// // ignore: must_be_immutable
// class DSCell extends StatelessWidget {
//   /// 构造
//   DSCell({
//     Key? key,
//     this.title,
//     this.titleWidget,
//     this.value,
//     this.valueWidget,
//     this.label,
//     this.labelWidget,
//     this.size = CellSize.normal,
//     this.leftIcon,
//     this.leftIconWidget,
//     this.rightIcon,
//     this.rightIconWidget,
//     this.border = true,
//     // this.required = false,
//     this.center = false,
//     this.arrowDirection,
//     this.onPress,
//     this.onLongPress,
//     this.theme,
//     this.styles,
//   }) : super(key: key);
//
//   /// 左侧标题
//   final String? title;
//
//   /// 左侧标题组件
//   final Widget? titleWidget;
//
//   /// 右侧内容
//   final String? value;
//
//   /// 右侧内容组件
//   final Widget? valueWidget;
//
//   /// 标题下方的描述信息
//   final String? label;
//
//   /// 标题下方的描述信息组件
//   final Widget? labelWidget;
//
//   /// 单元格大小，可选值为 normal large
//   final CellSize size;
//
//   /// 左侧图标
//   final IconData? leftIcon;
//
//   /// 左侧图标组件
//   final Widget? leftIconWidget;
//
//   /// 右侧图标
//   final IconData? rightIcon;
//
//   /// 右侧图标组件
//   final Widget? rightIconWidget;
//
//   /// 是否显示内边框
//   bool border;
//
//   /// 是否显示表单必填星号
//   // final bool required;
//
//   /// 是否使内容垂直居中
//   final bool center;
//
//   /// 箭头方向，可选值为 left right up down
//   final CellArrowDirection? arrowDirection;
//
//   /// 点击回调
//   final VoidCallback? onPress;
//
//   /// 长按回调
//   final VoidCallback? onLongPress;
//
//   /// 自定义主题
//   final DSCellTheme? theme;
//
//   /// 自定义样式
//   final DSCellStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSCellStyles get _styles => styles ?? DSCellStyles(theme: theme);
//
//   /// 是否可点击
//   bool get _clickable => onPress != null || onLongPress != null;
//
//   /// 是否含有标题
//   bool get hasTitle => titleWidget != null || title != null;
//
//   @override
//   Widget build(BuildContext context) {
//     final children = [
//       DSRow(
//         styles: _styles.getContentContainerStyles(size),
//         children: [
//           if (leftIconWidget != null || leftIcon != null) renderLeftIcon(),
//           if (hasTitle) renderTitle(),
//           if (valueWidget != null || value != null) renderValue(),
//           if (rightIconWidget != null ||
//               rightIcon != null ||
//               arrowDirection != null)
//             renderRightIcon(),
//         ],
//       ),
//       if (!center && (labelWidget != null || label != null)) renderLabel(),
//       if (border) const DSDivider(containerHorizontalPadding: 0)
//     ];
//     if (_clickable) {
//       return DSTouchable(
//         styles: _styles.getContainerStyles(),
//         activeOpacity: 1,
//         underlayColor: _styles.activeTheme.cellActiveColor,
//         onPress: onPress,
//         onLongPress: onLongPress,
//         children: children,
//       );
//     }
//     return DSView(
//       styles: _styles.getContainerStyles(),
//       children: children,
//     );
//   }
//
//   /// 单元格左侧图标
//   Widget renderLeftIcon() {
//     return DSView(
//       styles: _styles.getLeftIconContainerStyles(),
//       children: [
//         if (leftIconWidget != null)
//           leftIconWidget!
//         else if (leftIcon != null)
//           DSIcon(
//             leftIcon!,
//             size: _styles.activeTheme.cellIconSize,
//             color: _styles.activeTheme.cellTextColor,
//           ),
//       ],
//     );
//   }
//
//   /// 右侧方向图标
//   IconData get arrowIconData {
//     switch (arrowDirection!) {
//       case CellArrowDirection.left:
//         return DSIcons.arrowLeft;
//       case CellArrowDirection.right:
//         return DSIcons.arrow;
//       case CellArrowDirection.up:
//         return DSIcons.arrowUp;
//       case CellArrowDirection.down:
//         return DSIcons.arrowDown;
//     }
//   }
//
//   /// 单元格左侧图标
//   Widget renderRightIcon() {
//     return DSView(
//       styles: _styles.getRightIconContainerStyles(),
//       children: [
//         if (rightIconWidget != null)
//           rightIconWidget!
//         else if (rightIcon != null)
//           DSIcon(
//             rightIcon!,
//             size: _styles.activeTheme.cellIconSize,
//             color: _styles.activeTheme.cellRightIconColor,
//           )
//         else if (arrowDirection != null)
//           DSIcon(
//             arrowIconData,
//             size: _styles.activeTheme.cellIconSize,
//             color: _styles.activeTheme.cellRightIconColor,
//           )
//       ],
//     );
//   }
//
//   /// 单元格左侧标题
//   Widget renderTitle() {
//     return DSCol(
//       styles: _styles.getTitleContainerStyles(),
//       children: [
//         if (titleWidget != null)
//           titleWidget!
//         else if (title != null)
//           DSTextView(
//             text: title,
//             styles: _styles.getTitleStyles(size),
//           ),
//         if (center && (labelWidget != null || label != null)) renderLabel(),
//       ],
//     );
//   }
//
//   /// 单元格右侧内容
//   Widget renderValue() {
//     return DSCol(
//       styles: _styles.getValueContainerStyles(hasTitle: hasTitle),
//       children: [
//         if (valueWidget != null)
//           valueWidget!
//         else if (value != null)
//           DSTextView(
//             text: value,
//             styles: _styles.getValueStyles(size),
//           ),
//       ],
//     );
//   }
//
//   /// 单元格描述信息
//   Widget renderLabel() {
//     return DSView(
//       styles: _styles.getLabelContainerStyles(center: center),
//       children: [
//         if (labelWidget != null)
//           labelWidget!
//         else if (label != null)
//           DSTextView(
//             text: label,
//             styles: _styles.getLabelStyles(size),
//           ),
//       ],
//     );
//   }
// }
