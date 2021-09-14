// import 'dart:ui';
//
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:weclubbing_design/theme/theme_2.dart';
//
// ///标签栏主题数据
// class DSTabBarThemeData with Diagnosticable {
//   ///背景颜色
//   final Color? backgroundColor;
//
//   ///徽标颜色
//   final Color? badgeColor;
//
//   ///文本选中颜色
//   final Color? textActiveColor;
//
//   ///文本选中颜色
//   final Color? textInactiveColor;
//
//   ///文本大小
//   final double? textSize;
//
//   ///构造
//   const DSTabBarThemeData({
//     this.backgroundColor,
//     this.badgeColor,
//     this.textActiveColor,
//     this.textInactiveColor,
//     this.textSize,
//   });
//
//   ///亮色
//   const DSTabBarThemeData.light({
//     this.backgroundColor = Colors.white,
//     this.badgeColor = Colors.red,
//     this.textActiveColor = Colors.green,
//     this.textInactiveColor = Colors.blue,
//     this.textSize = 16.0,
//   });
//
//   ///暗色
//   const DSTabBarThemeData.dark({
//     this.backgroundColor = Colors.white,
//     this.badgeColor = Colors.red,
//     this.textActiveColor = Colors.blue,
//     this.textInactiveColor = Colors.black,
//     this.textSize = 16.0,
//   });
//
//   ///拷贝
//   DSTabBarThemeData copyWith({
//     Color? backgroundColor,
//     Color? badgeColor,
//     Color? textActiveColor,
//     Color? textInactiveColor,
//     double? textSize,
//   }) {
//     return DSTabBarThemeData(
//       backgroundColor: backgroundColor ?? this.backgroundColor,
//       badgeColor: badgeColor ?? this.badgeColor,
//       textActiveColor: textActiveColor ?? this.textActiveColor,
//       textInactiveColor: textInactiveColor ?? this.textInactiveColor,
//       textSize: textSize ?? this.textSize,
//     );
//   }
//
//   ///合并
//   DSTabBarThemeData merge(DSTabBarThemeData? other) {
//     return copyWith(
//       backgroundColor: other?.backgroundColor,
//       badgeColor: other?.badgeColor,
//       textActiveColor: other?.textActiveColor,
//       textInactiveColor: other?.textInactiveColor,
//       textSize: other?.textSize,
//     );
//   }
//
//   ///线性插值
//   static DSTabBarThemeData lerp(
//       DSTabBarThemeData? a, DSTabBarThemeData? b, double t) {
//     return DSTabBarThemeData(
//       backgroundColor: Color.lerp(a?.backgroundColor, b?.backgroundColor, t),
//       badgeColor: Color.lerp(a?.badgeColor, b?.badgeColor, t),
//       textActiveColor: Color.lerp(a?.textActiveColor, b?.textActiveColor, t),
//       textInactiveColor:
//           Color.lerp(a?.textInactiveColor, b?.textInactiveColor, t),
//       textSize: lerpDouble(a?.textSize, b?.textSize, t),
//     );
//   }
//
//   @override
//   int get hashCode {
//     final List<Object?> values = <Object?>[
//       backgroundColor,
//       badgeColor,
//       textActiveColor,
//       textInactiveColor,
//       textSize,
//     ];
//     return hashList(values);
//   }
//
//   @override
//   bool operator ==(Object other) {
//     if (identical(this, other)) return true;
//     if (other.runtimeType != runtimeType) return false;
//     return other is DSTabBarThemeData &&
//         other.backgroundColor == backgroundColor &&
//         other.badgeColor == badgeColor &&
//         other.textActiveColor == textActiveColor &&
//         other.textInactiveColor == textInactiveColor &&
//         other.textSize == textSize;
//   }
//
//   @override
//   void debugFillProperties(DiagnosticPropertiesBuilder properties) {
//     super.debugFillProperties(properties);
//     properties.add(DiagnosticsProperty<Color>(
//         'backgroundColor', backgroundColor,
//         defaultValue: null));
//     properties.add(DiagnosticsProperty<Color>('badgeColor', badgeColor,
//         defaultValue: null));
//     properties.add(DiagnosticsProperty<Color>(
//         'textActiveColor', textActiveColor,
//         defaultValue: null));
//     properties.add(DiagnosticsProperty<Color>(
//         'textInactiveColor', textInactiveColor,
//         defaultValue: null));
//     properties.add(
//         DiagnosticsProperty<double>('textSize', textSize, defaultValue: null));
//   }
// }
//
// ///标签页主题
// class DSTabBarTheme extends InheritedTheme {
//   ///主题数据
//   final DSTabBarThemeData data;
//
//   ///构造
//   const DSTabBarTheme({
//     Key? key,
//     required this.data,
//     required Widget child,
//   }) : super(key: key, child: child);
//
//   ///上下文主题数据
//   static DSTabBarThemeData of(BuildContext context) {
//     final DSTabBarTheme? tabBarTheme =
//         context.dependOnInheritedWidgetOfExactType<DSTabBarTheme>();
//     return DSTheme.of(context).tabBarThemeData.merge(tabBarTheme?.data);
//   }
//
//   @override
//   bool updateShouldNotify(DSTabBarTheme oldWidget) => data != oldWidget.data;
//
//   @override
//   Widget wrap(BuildContext context, Widget child) {
//     // TODO: implement wrap
//     return DSTabBarTheme(
//       data: data,
//       child: child,
//     );
//   }
//
//   @override
//   void debugFillProperties(DiagnosticPropertiesBuilder properties) {
//     super.debugFillProperties(properties);
//     data.debugFillProperties(properties);
//   }
// }
