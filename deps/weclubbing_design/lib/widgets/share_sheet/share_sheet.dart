// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import '../action_sheet/action_sheet.dart';
//
// import 'share_sheet_model_styles.dart';
// import 'share_sheet_styles.dart';
//
// /// 分享项
// class DSShareModel {
//   /// 标题
//   String? title;
//
//   /// 描述
//   String? description;
//
//   /// 分享图标
//   IconData? iconData;
//
//   /// 分享图标组件
//   Widget? icon;
//
//   /// 分享组件
//   Widget? shareView;
//
//   /// 标题样式
//   DSTextViewStyles? titleStyles;
//
//   /// 描述样式
//   DSTextViewStyles? descriptionStyles;
//
//   /// 是否可点
//   bool disabled;
//
//   /// 图标大小
//   double? iconSize;
//
//   DSShareSheetModelStyles? styles;
//
//   Color? color;
//
//   DSShareSheetModelStyles get _styles => styles ?? DSShareSheetModelStyles();
//
//   /// 分享项
//   DSShareModel({
//     this.title,
//     this.description,
//     this.iconData,
//     this.icon,
//     this.color,
//     this.shareView,
//     this.styles,
//     this.disabled = true,
//   }) : assert(icon != null || iconData != null || shareView != null);
// }
//
// /// 分享面板
// class DSShareSheet {
//   /// 弹出
//   static void show<T>({
//     List<T>? options,
//     String title = "立即分享给好友",
//     String? description,
//     bool isScroll = false,
//     Function(int)? select,
//     Function? cancel,
//     Function? close,
//     Function? open,
//     String cancelTitle = "取消",
//     bool clickOverlay = true,
//     DSShareSheetStyles? styles,
//   }) {
//     if (options is List<DSShareModel> || options is List<List<DSShareModel>>) {
//       DSShareSheetStyles _styles = styles ?? DSShareSheetStyles();
//
//       Widget content = Container();
//
//       if (options is List<DSShareModel>) {
//         double spacing = 0;
//         double verticalPadding = 0;
//         List<Widget> list = (options ?? []).asMap().keys.map((index) {
//           final DSShareModel model = options![index] as DSShareModel;
//           verticalPadding = model._styles.activeTheme.verticalPadding!;
//           spacing = model._styles.activeTheme.spacing!;
//           return DSTouchable(
//             onPress: () {
//               DSToast.showmessage(index.toString());
//             },
//             styles: DSViewStyles(
//                 justifyContentSize: DSViewStylesJustifyContentSize.min,
//                 flexDirection: DSViewStylesFlexDirection.column,
//                 alignItems: DSViewStylesAlignItems.center,
//                 marginRight:
//                     isScroll ? model._styles.activeTheme.marginRight : 0),
//             children: [
//               model.shareView ??
//                   model.icon ??
//                   DSIcon(
//                     model.iconData!,
//                     size: model.iconSize ?? model._styles.activeTheme.iconSize,
//                     color: model.color ?? model._styles.activeTheme.color,
//                     styles: DSViewStyles(
//                         marginBottom: model._styles.activeTheme.spacing),
//                   ),
//               if (model.shareView == null)
//                 DSTextView(
//                   text: model.title,
//                   styles: model.titleStyles,
//                 ),
//               if (model.shareView == null)
//                 DSTextView(
//                   text: model.description,
//                   styles: model.descriptionStyles,
//                 ),
//             ],
//           );
//         }).toList();
//
//         content = DSView(
//           styles: DSViewStyles(
//             paddingLeft: isScroll ? _styles.activeTheme.marginLeft : 0,
//             paddingTop: verticalPadding,
//             paddingBottom: verticalPadding,
//             justifyContent: DSViewStylesJustifyContent.spaceAround,
//             justifyContentSize: DSViewStylesJustifyContentSize.max,
//           ),
//           children: list,
//         );
//       } else if (options is List<List<DSShareModel>>) {
//         int count = 0;
//         if ((options ?? []).isNotEmpty) {
//           for (int i = 0; i < options!.length; i++) {
//             if (count < (options[i] as List).length) {
//               count = (options[i] as List).length;
//             }
//           }
//         }
//
//         final List<Widget> children = [];
//         for (int i = 0; i < (options ?? []).length; i++) {
//           final List<DSShareModel> list = options![i] as List<DSShareModel>;
//           final List<Widget> temp = [];
//           double tempWidth = 0;
//           double spacing = 0;
//           double verticalPadding = 0;
//           for (int j = 0; j < count; j++) {
//             if (j < list.length) {
//               final DSShareModel model = list[j];
//               tempWidth = model._styles.activeTheme.iconSize!;
//               spacing = model._styles.activeTheme.spacing!;
//               verticalPadding = model._styles.activeTheme.verticalPadding!;
//               temp.add(DSView(
//                 styles: DSViewStyles(
//                     justifyContentSize: DSViewStylesJustifyContentSize.min,
//                     flexDirection: DSViewStylesFlexDirection.column,
//                     alignItems: DSViewStylesAlignItems.center,
//                     marginRight:
//                         isScroll ? model._styles.activeTheme.marginRight : 0),
//                 children: [
//                   model.shareView ??
//                       model.icon ??
//                       DSIcon(
//                         model.iconData!,
//                         size: model.iconSize ??
//                             model._styles.activeTheme.iconSize,
//                         color: model.color ?? model._styles.activeTheme.color,
//                         styles: DSViewStyles(
//                             marginBottom: model._styles.activeTheme.spacing),
//                       ),
//                   if (model.shareView == null)
//                     DSTextView(
//                       text: model.title,
//                       styles: model.titleStyles,
//                     )
//                 ],
//               ));
//             } else {
//               temp.add(DSView(
//                 styles: DSViewStyles(
//                     width: tempWidth, marginRight: isScroll ? spacing : 0),
//               ));
//             }
//           }
//           children.add(DSView(
//             styles: DSViewStyles(
//               paddingLeft: isScroll ? _styles.activeTheme.marginLeft : 0,
//               paddingTop: verticalPadding,
//               paddingBottom: verticalPadding,
//               justifyContent: DSViewStylesJustifyContent.spaceAround,
//               justifyContentSize: DSViewStylesJustifyContentSize.max,
//             ),
//             children: temp,
//           ));
//         }
//
//         content = DSView(
//           styles: DSViewStyles(
//             flexDirection: DSViewStylesFlexDirection.column,
//           ),
//           children: children,
//         );
//       }
//
//       if (isScroll) {
//         content = SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: content,
//         );
//       }
//
//       DSActionSheet.show(
//         title: title,
//         cancelTitle: cancelTitle,
//         closeable: false,
//         child: DSView(
//           styles: _styles.getContainerStyles(),
//           children: [
//             if (description != null)
//               DSView(
//                 styles: DSViewStyles(
//                     justifyContent: DSViewStylesJustifyContent.center),
//                 children: [
//                   DSTextView(
//                     text: description,
//                     styles: _styles.getDescriptionStyles(),
//                   )
//                 ],
//               ),
//             content
//           ],
//         ),
//       );
//     }
//   }
// }
