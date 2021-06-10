// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
// import 'popup.dart';
// import 'popup_theme.dart';
//
// ///popup样式
// class DSPopupStyles extends ExtendTheme<DSPopupTheme> {
//   ///构造
//   DSPopupStyles({
//     this.theme,
//     this.containerStyles,
//   });
//
//   ///自定义主题
//   DSPopupTheme? theme;
//
//   ///外层样式
//   DSViewStyles? containerStyles;
//
//   ///背景样式
//   DSViewStyles? backgroundStyles;
//
//   /// 当前组件主题(Null safety)
//   DSPopupTheme get activeTheme => componentTheme!.merge(theme);
//
//   ///外层样式
//   DSViewStyles getContainerStyles(DSPopupIconPosition iconPosition,
//       DSPopupPosition position, BuildContext context) {
//     final DSViewStyles styles = DSViewStyles(
//         height: (position == DSPopupPosition.left ||
//                 position == DSPopupPosition.right)
//             ? MediaQuery.of(context).size.height
//             : null,
//         width: (position == DSPopupPosition.top ||
//                 position == DSPopupPosition.bottom)
//             ? MediaQuery.of(context).size.width
//             : null,
//         flexDirection: getContainerDirection(iconPosition),
// //        backgroundColor:
// //            containerStyles?.backgroundColor ?? activeTheme.backgroundColor,
//         justifyContentSize: DSViewStylesJustifyContentSize.min,
//         alignItems: getIconPosition(iconPosition),
//         borderRadius: containerStyles?.borderRadius ?? activeTheme.borderRadio);
//     return styles.merge(containerStyles);
//   }
//
//   ///
//   DSViewStylesAlignItems getIconPosition(DSPopupIconPosition iconPosition) {
//     DSViewStylesAlignItems alignItems;
//     if (iconPosition == DSPopupIconPosition.topLeft ||
//         iconPosition == DSPopupIconPosition.bottomLeft) {
//       alignItems = DSViewStylesAlignItems.flexStart;
//     } else if (iconPosition == DSPopupIconPosition.topCenter ||
//         iconPosition == DSPopupIconPosition.bottomCenter) {
//       alignItems = DSViewStylesAlignItems.center;
//     } else if (iconPosition == DSPopupIconPosition.topRight ||
//         iconPosition == DSPopupIconPosition.bottomRight) {
//       alignItems = DSViewStylesAlignItems.flexEnd;
//     } else {
//       alignItems = DSViewStylesAlignItems.center;
//     }
//     return alignItems;
//   }
//
//   ///获取展示内容的方向
//   DSViewStylesFlexDirection getContainerDirection(
//       DSPopupIconPosition iconPosition) {
//     if (iconPosition == DSPopupIconPosition.topLeft ||
//         iconPosition == DSPopupIconPosition.topCenter ||
//         iconPosition == DSPopupIconPosition.topRight) {
//       return DSViewStylesFlexDirection.column;
//     } else if (iconPosition == DSPopupIconPosition.bottomLeft ||
//         iconPosition == DSPopupIconPosition.bottomCenter ||
//         iconPosition == DSPopupIconPosition.bottomRight) {
//       return DSViewStylesFlexDirection.columnReverse;
//     } else if (iconPosition == DSPopupIconPosition.leftCenter) {
//       return DSViewStylesFlexDirection.row;
//     } else {
//       return DSViewStylesFlexDirection.rowReverse;
//     }
//   }
//
//   ///获取Icon的对齐方式
//   DSViewStyles getIconStyles(DSPopupPosition position,
//       DSPopupIconPosition iconPosition, BuildContext context) {
//     double marginTop = 0;
//     double marginBottom = 0;
//
//     if (iconPosition == DSPopupIconPosition.topRight ||
//         iconPosition == DSPopupIconPosition.topCenter ||
//         iconPosition == DSPopupIconPosition.topLeft) {
//       if (position != DSPopupPosition.center &&
//           position != DSPopupPosition.bottom) {
//         marginTop = MediaQuery.of(context).padding.top;
//       }
//     } else if (iconPosition == DSPopupIconPosition.bottomRight ||
//         iconPosition == DSPopupIconPosition.bottomCenter ||
//         iconPosition == DSPopupIconPosition.bottomLeft) {
//       if (position != DSPopupPosition.center &&
//           position != DSPopupPosition.top) {
//         marginBottom = MediaQuery.of(context).padding.bottom;
//       }
//     }
//
//     return DSViewStyles(
//       height: 45,
//       marginTop: marginTop,
//       marginBottom: marginBottom,
//       alignItems: DSViewStylesAlignItems.center,
//       justifyContentSize: DSViewStylesJustifyContentSize.min,
//       paddingHorizontal: 10,
//     );
//   }
//
//   ///背景样式
//   DSViewStyles getBackgroundStyles(DSPopupPosition position) {
//     return position != DSPopupPosition.center
//         ? DSViewStyles(
//             display: DSViewStylesDisplay.flex,
//             flexDirection: (position == DSPopupPosition.left ||
//                     position == DSPopupPosition.right)
//                 ? DSViewStylesFlexDirection.row
//                 : DSViewStylesFlexDirection.column,
//             justifyContent: (position == DSPopupPosition.left ||
//                     position == DSPopupPosition.top)
//                 ? DSViewStylesJustifyContent.flexStart
//                 : DSViewStylesJustifyContent.flexEnd,
//           )
//         : DSViewStyles(
//             justifyContent: DSViewStylesJustifyContent.center,
//             alignItems: DSViewStylesAlignItems.center,
//           );
//   }
// }
