// import 'dart:ui';
//
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:weclubbing_design/theme/theme_2.dart';
//
// ///标签页主题数据
// class DSTabViewThemeData with Diagnosticable {
//   /// 指示器颜色
//   final Color? indicatorColor;
//
//   /// 指示器宽度
//   final double? indicatorWidth;
//
//   /// 指示器高度
//   final double? indicatorHeight;
//
//   /// 右侧文本颜色
//   final Color? rightColor;
//
//   /// 右侧文本大小
//   final double? textFontSize;
//
//   ///Item大小
//   final double? itemSize;
//
//   ///Item颜色
//   final Color? itemColor;
//
//   ///构造
//   const DSTabViewThemeData({
//     this.indicatorColor,
//     this.indicatorWidth,
//     this.indicatorHeight,
//     this.rightColor,
//     this.textFontSize,
//     this.itemSize,
//     this.itemColor,
//   });
//
//   ///亮色
//   const DSTabViewThemeData.light({
//     this.indicatorColor = Colors.blue,
//     this.indicatorWidth = 50.0,
//     this.indicatorHeight = 50.0,
//     this.rightColor = Colors.blue,
//     this.textFontSize = 16.0,
//     this.itemSize = 22.0,
//     this.itemColor = Colors.black,
//   });
//
//   ///暗色
//   const DSTabViewThemeData.dark({
//     this.indicatorColor = Colors.blue,
//     this.indicatorWidth = 50.0,
//     this.indicatorHeight = 50.0,
//     this.rightColor = Colors.blue,
//     this.textFontSize = 16.0,
//     this.itemSize = 18.0,
//     this.itemColor = Colors.black,
//   });
//
//   ///拷贝
//   DSTabViewThemeData copyWith({
//     Color? indicatorColor,
//     double? indicatorWidth,
//     double? indicatorHeight,
//     Color? rightColor,
//     double? textFontSize,
//     double? itemSize,
//     Color? itemColor,
//   }) {
//     return DSTabViewThemeData(
//       indicatorColor: indicatorColor ?? this.indicatorColor,
//       indicatorWidth: indicatorWidth ?? this.indicatorWidth,
//       indicatorHeight: indicatorHeight ?? this.indicatorHeight,
//       rightColor: rightColor ?? this.rightColor,
//       textFontSize: textFontSize ?? this.textFontSize,
//       itemSize: itemSize ?? this.itemSize,
//       itemColor: itemColor ?? this.itemColor,
//     );
//   }
//
//   ///合并
//   DSTabViewThemeData merge(DSTabViewThemeData? other) {
//     return copyWith(
//       indicatorColor: other?.indicatorColor,
//       indicatorWidth: other?.indicatorWidth,
//       indicatorHeight: other?.indicatorHeight,
//       rightColor: other?.rightColor,
//       textFontSize: other?.textFontSize,
//       itemSize: other?.itemSize,
//       itemColor: other?.itemColor,
//     );
//   }
//
//   ///线性插值
//   static DSTabViewThemeData lerp(
//       DSTabViewThemeData? a, DSTabViewThemeData? b, double t) {
//     return DSTabViewThemeData(
//       indicatorColor: Color.lerp(a?.indicatorColor, b?.indicatorColor, t),
//       indicatorWidth: lerpDouble(a?.indicatorWidth, b?.indicatorWidth, t),
//       indicatorHeight: lerpDouble(a?.indicatorHeight, b?.indicatorHeight, t),
//       rightColor: Color.lerp(a?.rightColor, b?.rightColor, t),
//       textFontSize: lerpDouble(a?.textFontSize, b?.textFontSize, t),
//       itemSize: lerpDouble(a?.itemSize, b?.itemSize, t),
//       itemColor: Color.lerp(a?.itemColor, b?.itemColor, t),
//     );
//   }
//
//   @override
//   int get hashCode {
//     final List<Object?> values = <Object?>[
//       indicatorColor,
//       indicatorWidth,
//       indicatorHeight,
//       rightColor,
//       textFontSize,
//       itemSize,
//       itemColor,
//     ];
//     return hashList(values);
//   }
//
//   @override
//   bool operator ==(Object other) {
//     if (identical(this, other)) return true;
//     if (other.runtimeType != runtimeType) return false;
//     return other is DSTabViewThemeData &&
//         other.indicatorColor == indicatorColor &&
//         other.indicatorWidth == indicatorWidth &&
//         other.indicatorHeight == indicatorHeight &&
//         other.rightColor == rightColor &&
//         other.textFontSize == textFontSize &&
//         other.itemSize == itemSize &&
//         other.itemColor == itemColor;
//   }
//
//   @override
//   void debugFillProperties(DiagnosticPropertiesBuilder properties) {
//     super.debugFillProperties(properties);
//     properties.add(DiagnosticsProperty<Color>('indicatorColor', indicatorColor,
//         defaultValue: null));
//     properties.add(DiagnosticsProperty<double>('indicatorWidth', indicatorWidth,
//         defaultValue: null));
//     properties.add(DiagnosticsProperty<double>(
//         'indicatorHeight', indicatorHeight,
//         defaultValue: null));
//     properties.add(DiagnosticsProperty<Color>('rightColor', rightColor,
//         defaultValue: null));
//     properties.add(DiagnosticsProperty<double>('textFontSize', textFontSize,
//         defaultValue: null));
//     properties.add(
//         DiagnosticsProperty<double>('itemSize', itemSize, defaultValue: null));
//     properties.add(
//         DiagnosticsProperty<Color>('itemColor', itemColor, defaultValue: null));
//   }
// }
//
// ///标签页主题
// class DSTabViewTheme extends InheritedTheme {
//   ///主题数据
//   final DSTabViewThemeData data;
//
//   ///构造
//   const DSTabViewTheme({
//     Key? key,
//     required this.data,
//     required Widget child,
//   }) : super(key: key, child: child);
//
//   ///上下文主题数据
//   static DSTabViewThemeData of(BuildContext context) {
//     final DSTabViewTheme? tabViewTheme =
//         context.dependOnInheritedWidgetOfExactType<DSTabViewTheme>();
//     return DSTheme.of(context).tabViewThemeData.merge(tabViewTheme?.data);
//   }
//
//   @override
//   bool updateShouldNotify(DSTabViewTheme oldWidget) => data != oldWidget.data;
//
//   @override
//   Widget wrap(BuildContext context, Widget child) {
//     return DSTabViewTheme(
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
