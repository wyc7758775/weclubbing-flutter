// import 'package:flutter/material.dart';
//
//
//
// /// 分割线
// class DSDivider extends StatelessWidget {
//   /// 初始化
//   const DSDivider({
//     Key? key,
//     this.text,
//     this.dashed = false,
//     this.hairline = true,
//     this.borderColor,
//     this.textColor,
//     this.containerHorizontalPadding,
//     this.contentLeftWidth,
//     this.contentRightWidth,
//     this.contentPosition = DSDividerContentTypes.center,
//     this.theme,
//     this.styles,
//   }) : super(key: key);
//
//   /// 文字
//   final String? text;
//
//   /// TODO 是否使用虚线（等待原生支持）
//   final bool dashed;
//
//   /// 是否使用 0.5 线
//   final bool hairline;
//
//   /// 线颜色
//   final Color? borderColor;
//
//   /// 文字颜色
//   final Color? textColor;
//
//   /// 外层横向内边距
//   final double? containerHorizontalPadding;
//
//   /// 左线宽度
//   final double? contentLeftWidth;
//
//   /// 右线宽度
//   final double? contentRightWidth;
//
//   /// 内容位置，可选值为 left center right
//   final DSDividerContentTypes contentPosition;
//
//   /// 自定义主题
//   final DSDividerTheme? theme;
//
//   /// 自定义样式
//   final DSDividerStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSDividerStyles get _styles => styles ?? DSDividerStyles(theme: theme);
//
//   @override
//   Widget build(BuildContext context) {
//     return DSRow(
//       styles: _styles.getContainerStyles(
//           containerHorizontalPadding: containerHorizontalPadding),
//       children: [
//         renderLine(
//           lineStyles: contentPosition == DSDividerContentTypes.left
//               ? _styles.getContentLeftLineStyles(
//                   hairline: hairline,
//                   dashed: dashed,
//                   borderColor: borderColor,
//                   contentLeftWidth: contentLeftWidth,
//                 )
//               : null,
//         ),
//         renderContent(),
//         renderLine(
//           lineStyles: contentPosition == DSDividerContentTypes.right
//               ? _styles.getContentRightLineStyles(
//                   hairline: hairline,
//                   dashed: dashed,
//                   borderColor: borderColor,
//                   contentRightWidth: contentRightWidth,
//                 )
//               : null,
//         ),
//       ],
//     );
//   }
//
//   /// 分割线
//   Widget renderLine({DSViewStyles? lineStyles}) {
//     return DSCol(
//       styles: _styles
//           .getContentLineStyles(
//             hairline: hairline,
//             dashed: dashed,
//             borderColor: borderColor,
//           )
//           .merge(lineStyles),
//       children: [DSView()],
//     );
//   }
//
//   /// 内容
//   Widget renderContent() {
//     if (text == null) {
//       return DSView();
//     }
//     return DSView(
//       styles: _styles.getContentStyles(),
//       children: [
//         DSTextView(
//           styles: _styles.getContentTextStyles(textColor: textColor),
//           text: text,
//         )
//       ],
//     );
//   }
// }
