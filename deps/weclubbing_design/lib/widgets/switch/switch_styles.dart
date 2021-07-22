// import 'package:flutter/material.dart';
//
// import '../helpers/extend_theme.dart';
//
// /// 开关样式
// class DSSwitchStyles extends ExtendTheme<DSSwitchTheme> {
//   /// 构造
//   DSSwitchStyles({
//     this.theme,
//     this.containerStyles,
//     this.circleStyles,
//   });
//
//   /// 自定义主题
//   DSSwitchTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 外层样式
//   final DSViewStyles? circleStyles;
//
//   /// 当前组件主题(Null safety)
//   DSSwitchTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 默认外层样式
//   DSViewStyles get defaultContainerStyles => DSViewStyles(
//         padding: 0,
//         paddingBottom: 0,
//         paddingHorizontal: 0,
//         paddingLeft: 0,
//         paddingRight: 0,
//         paddingTop: 0,
//         paddingVertical: 0,
//         borderWidth: 0,
//         borderTopWidth: 0,
//         borderBottomWidth: 0,
//         borderLeftWidth: 0,
//         borderRightWidth: 0,
//         borderRadius: 0,
//         borderTopLeftRadius: 0,
//         borderTopRightRadius: 0,
//         borderBottomLeftRadius: 0,
//         borderBottomRightRadius: 0,
//         opacity: 1,
//         backgroundColor: Colors.transparent,
//       );
//
//   /// 外层样式
//   DSViewStyles getContainerStyles({double? size}) => DSViewStyles()
//       .merge(containerStyles)
//       .merge(defaultContainerStyles)
//       .copyWith(
//         width: size != null ? size * 2 : activeTheme.switchWidth,
//         height: size ?? activeTheme.switchHeight,
//         padding: activeTheme.switchPadding,
//         paddingTop: activeTheme.switchPadding,
//         paddingBottom: activeTheme.switchPadding,
//         paddingLeft: activeTheme.switchPadding,
//         paddingRight: activeTheme.switchPadding,
//         paddingVertical: activeTheme.switchPadding,
//         paddingHorizontal: activeTheme.switchPadding,
//         borderRadius: (size ?? activeTheme.switchHeight) / 2,
//         borderTopLeftRadius: (size ?? activeTheme.switchHeight) / 2,
//         borderTopRightRadius: (size ?? activeTheme.switchHeight) / 2,
//         borderBottomLeftRadius: (size ?? activeTheme.switchHeight) / 2,
//         borderBottomRightRadius: (size ?? activeTheme.switchHeight) / 2,
//         flexDirection: DSViewStylesFlexDirection.row,
//         justifyContent: DSViewStylesJustifyContent.flexStart,
//         alignItems: DSViewStylesAlignItems.center,
//       );
//
//   /// 外层样式
//   DSViewStyles getCircleStyles({double? size}) => DSViewStyles(
//         width: (size ?? activeTheme.switchSize) - activeTheme.switchPadding,
//         height: (size ?? activeTheme.switchSize) - activeTheme.switchPadding,
//         borderRadius:
//             ((size ?? activeTheme.switchSize) - activeTheme.switchPadding) / 2,
//         flexDirection: DSViewStylesFlexDirection.row,
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: DSViewStylesAlignItems.center,
//         backgroundColor: activeTheme.switchCircleColor,
//         shadows: const <BoxShadow>[
//           BoxShadow(
//             color: Color(0x26000000),
//             offset: Offset(0, 3),
//             blurRadius: 8.0,
//           ),
//           BoxShadow(
//             color: Color(0x0F000000),
//             offset: Offset(0, 3),
//             blurRadius: 1.0,
//           ),
//         ],
//       ).merge(circleStyles);
//
//   /// 最大平移
//   double getMaxTranslateX({double? size}) {
//     final containerStyles = getContainerStyles(size: size);
//     final circleStyles = getCircleStyles(size: size);
//     assert(containerStyles.computedMaxWidth != null &&
//         circleStyles.computedMaxWidth != null);
//     return containerStyles.computedMaxWidth! -
//         activeTheme.switchPadding * 2 -
//         circleStyles.computedMaxWidth!;
//   }
// }
