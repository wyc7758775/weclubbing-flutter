// import 'package:flutter/material.dart';
//
//
//
// /// 宫格
// class DSGrid extends StatelessWidget {
//   /// 构造
//   const DSGrid({
//     Key? key,
//     this.itemHeight,
//     this.columnNum = 4,
//     this.gutter = 0,
//     this.border = true,
//     this.square = false,
//     this.theme,
//     this.styles,
//     required this.children,
//   })  : assert(columnNum > 0),
//         assert(gutter >= 0),
//         assert(children.length != 0),
//         super(key: key);
//
//   /// 宫格 item 高
//   final double? itemHeight;
//
//   /// 列数
//   final int columnNum;
//
//   /// 格子之间的间距
//   final double gutter;
//
//   /// 是否显示边框
//   final bool border;
//
//   /// 是否将格子固定为正方形
//   final bool square;
//
//   /// 自定义主题
//   final DSGridTheme? theme;
//
//   /// 自定义样式
//   final DSGridStyles? styles;
//
//   /// 子项
//   final List<DSGridItem> children;
//
//   /// 当前组件样式(Null Safety)
//   DSGridStyles get _styles => styles ?? DSGridStyles(theme: theme);
//
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//         builder: (BuildContext context, BoxConstraints constraints) {
//       final double gridWidth = constraints.maxWidth;
//       final rowWidth = gridWidth / columnNum - gutter;
//       final rowHeight = square
//           ? rowWidth
//           : ((itemHeight ?? _styles.activeTheme.gridItemHeight) - gutter);
//
//       DSViewStyles styles = _styles.getContainerStyles(
//         border: border && gutter == 0,
//       );
//       styles = styles.copyWith(
//         width: gridWidth,
//       );
//       return DSView(
//         styles: styles,
//         children: getRows(gridWidth, rowWidth, rowHeight),
//       );
//     });
//   }
//
//   /// 行列表
//   List<Widget> getRows(double gridWidth, double rowWidth, double rowHeight) {
//     final decoration = border
//         ? BoxDecoration(
//             border: Border.all(
//               color: _styles.themeConfig.base.borderColor,
//               width: _styles.themeConfig.base.borderWidthHairline /
//                   (gutter == 0 ? 2 : 1),
//             ),
//           )
//         : null;
//     DSViewStyles styles = _styles.getRowContainerStyles().copyWith(
//           width: gridWidth,
//           height: rowHeight,
//           paddingHorizontal: gutter / 2,
//         );
//     if (square) {
//       styles = styles.copyWith(height: rowWidth);
//     }
//     final List<Widget> rows = [];
//     List<Widget> rowItems = [];
//     final length = children.length;
//     for (int index = 0; index < length; index++) {
//       rowItems.add(
//         Container(
//           width: rowWidth,
//           height: rowHeight,
//           decoration: decoration,
//           child: children[index],
//         ),
//       );
//       if (rowItems.length == columnNum) {
//         rows.add(
//           DSRow(
//             styles: styles,
//             children: [...rowItems],
//           ),
//         );
//         if (rows.length < columnNum) {
//           rows.add(
//             SizedBox(
//               width: gridWidth,
//               height: gutter,
//             ),
//           );
//         }
//         rowItems = [];
//       }
//     }
//     if (rowItems.isNotEmpty) {
//       final leftNum = columnNum - rowItems.length;
//       rowItems.addAll(List.generate(
//         leftNum,
//         (index) {
//           return Container(
//             width: rowWidth,
//             height: rowHeight,
//             decoration: decoration,
//             child: DSGridItem(theme: theme),
//           );
//         },
//       ));
//       rows.add(
//         DSRow(
//           styles: styles,
//           children: [...rowItems],
//         ),
//       );
//       rowItems = [];
//     }
//     return rows;
//   }
// }
