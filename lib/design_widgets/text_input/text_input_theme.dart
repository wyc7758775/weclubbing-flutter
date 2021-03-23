// import 'package:flutter/material.dart';
//
// /// 设计规范-组件规范-徽标规范
// class DSSearchTheme {
//   /// 构造
//   DSSearchTheme({
//     required this.searchPadding,
//     required this.searchBackgroundColor,
//     required this.searchContentBackgroundColor,
//     required this.searchInputHeight,
//     required this.searchLabelPadding,
//     required this.searchLabelColor,
//     required this.searchLabelFontSize,
//     required this.searchLeftIconColor,
//     required this.searchActionPadding,
//     required this.searchActionTextColor,
//     required this.searchActionFontSize,
//   });
//
//   /// 内边距
//   final double searchPadding;
//
//   /// 背景颜色
//   final Color searchBackgroundColor;
//
//   /// 内容背景颜色
//   final Color searchContentBackgroundColor;
//
//   /// 输入框高度
//   final double searchInputHeight;
//
//   /// 左侧文本内边距
//   final double searchLabelPadding;
//
//   /// 左侧文本字体颜色
//   final Color searchLabelColor;
//
//   /// 左侧文本字体大小
//   final double searchLabelFontSize;
//
//   /// 左侧图标颜色
//   final Color searchLeftIconColor;
//
//   /// 右侧文本内边距
//   final double searchActionPadding;
//
//   /// 右侧文本字体颜色
//   final Color searchActionTextColor;
//
//   /// 右侧文本字体大小
//   final double searchActionFontSize;
//
//   /// 复制
//   DSSearchTheme copyWith({
//     double? searchPadding,
//     Color? searchBackgroundColor,
//     Color? searchContentBackgroundColor,
//     double? searchInputHeight,
//     double? searchLabelPadding,
//     Color? searchLabelColor,
//     double? searchLabelFontSize,
//     Color? searchLeftIconColor,
//     double? searchActionPadding,
//     Color? searchActionTextColor,
//     double? searchActionFontSize,
//   }) {
//     return DSSearchTheme(
//       searchPadding: searchPadding ?? this.searchPadding,
//       searchBackgroundColor:
//           searchBackgroundColor ?? this.searchBackgroundColor,
//       searchContentBackgroundColor:
//           searchContentBackgroundColor ?? this.searchContentBackgroundColor,
//       searchInputHeight: searchInputHeight ?? this.searchInputHeight,
//       searchLabelPadding: searchLabelPadding ?? this.searchLabelPadding,
//       searchLabelColor: searchLabelColor ?? this.searchLabelColor,
//       searchLabelFontSize: searchLabelFontSize ?? this.searchLabelFontSize,
//       searchLeftIconColor: searchLeftIconColor ?? this.searchLeftIconColor,
//       searchActionPadding: searchActionPadding ?? this.searchActionPadding,
//       searchActionTextColor:
//           searchActionTextColor ?? this.searchActionTextColor,
//       searchActionFontSize: searchActionFontSize ?? this.searchActionFontSize,
//     );
//   }
//
//   /// 合并
//   DSSearchTheme merge(DSSearchTheme? other) {
//     return copyWith(
//       searchPadding: other?.searchPadding,
//       searchBackgroundColor: other?.searchBackgroundColor,
//       searchContentBackgroundColor: other?.searchContentBackgroundColor,
//       searchInputHeight: other?.searchInputHeight,
//       searchLabelPadding: other?.searchLabelPadding,
//       searchLabelColor: other?.searchLabelColor,
//       searchLabelFontSize: other?.searchLabelFontSize,
//       searchLeftIconColor: other?.searchLeftIconColor,
//       searchActionPadding: other?.searchActionPadding,
//       searchActionTextColor: other?.searchActionTextColor,
//       searchActionFontSize: other?.searchActionFontSize,
//     );
//   }
//
//   /// 属性值
//   T? keyValue<T>(String key) {
//     final map = toMap();
//     if (map.containsKey(key) && map[key] is T) {
//       return map[key] as T;
//     }
//     return null;
//   }
//
//   /// 序列化
//   Map<String, dynamic> toMap() => <String, dynamic>{
//         "searchPadding": searchPadding,
//         "searchBackgroundColor": searchBackgroundColor,
//         "searchContentBackgroundColor": searchContentBackgroundColor,
//         "searchInputHeight": searchInputHeight,
//         "searchLabelPadding": searchLabelPadding,
//         "searchLabelColor": searchLabelColor,
//         "searchLabelFontSize": searchLabelFontSize,
//         "searchLeftIconColor": searchLeftIconColor,
//         "searchActionPadding": searchActionPadding,
//         "searchActionTextColor": searchActionTextColor,
//         "searchActionFontSize": searchActionFontSize,
//       };
// }
