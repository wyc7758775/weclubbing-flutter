// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import 'package:get/get.dart' as getx;
//
// import '../../weclubbing_design.dart';
// import 'action_sheet_model_styles.dart';
// import 'action_sheet_styles.dart';
//
//
// /// 动作面板选项
// class DSActionModel {
//   /// 主标题
//   String? title;
//
//   /// 副标题
//   String? description;
//
//   /// 是否禁用
//   bool? disabled;
//
//   /// 样式
//   DSActionSheetModelStyles? styles;
//
//   DSActionSheetModelStyles get _styles => styles ?? DSActionSheetModelStyles();
//
//   /// 构造函数
//   DSActionModel({
//     required this.title,
//     this.description,
//     this.disabled = true,
//     this.styles,
//   });
// }
//
// /// 动作面板
// class DSActionSheet {
//   /// 展示
//   static void show({
//     List<DSActionModel>? actions,
//     String? title,
//     String? cancelTitle,
//     bool showCancel = false,
//     bool closeable = false,
//     Widget? closeWidget,
//     Widget? child,
//     bool round = true,
//     bool overlay = true,
//     bool closeOutSide = true,
//     DSActionSheetStyles? styles,
//     Function(int)? select,
//     Function? iconClick,
//     Function? cancel,
//     Function? open,
//     Function? close,
//     Function? overlayClick,
//   }) {
//     /*
//     List<Widget> list = [];
//     if (title != null || closeable) {
//       list.add(DSView(
//         styles: DSViewStyles(
//           paddingBottom: 20,
//           justifyContentSize: DSViewStylesJustifyContentSize.max,
//           alignItems: DSViewStylesAlignItems.center,
//         ),
//         children: [
//           DSView(
//             styles: DSViewStyles(
//                 paddingLeft: closeable ? 50 : 0,
//                 justifyContent: DSViewStylesJustifyContent.center,
//                 alignItems: DSViewStylesAlignItems.center,
//                 flex: 1),
//             children: [
//               if (title != null)
//                 DSTextView(
//                   text: title,
//                   styles: titleStyles,
//                 )
//             ],
//           ),
//           if (closeable)
//             DSTouchable(
//               onPress: () {
//                 if (iconClick != null) {
//                   iconClick();
//                 } else {
//                   DSPopup.dismiss();
//                 }
//               },
//               child: closeWidget ??
//                   DSIcon(
//                     DSIcons.close,
//                     size: 20,
//                     color: Colors.black,
//                     styles: DSViewStyles(paddingRight: 20, paddingLeft: 10),
//                   ),
//             )
//         ],
//       ));
//     }
//     if (actions != null) {
//       list.addAll(actions.asMap().keys.map((index) {
//         return InkWell(
//           onTap: () {
//             if (select != null) {
//               select(index);
//             }
//           },
//           child: Container(
//             height: 45,
//             child: Center(
//               child: Text(actions[index].title!),
//             ),
//           ),
//         );
//       }).toList());
//     }
//     if (cancelTitle != null) {
//       list.add(DSDivider(
//         styles: DSDividerStyles(
//           contentLeftLineStyles: DSViewStyles(height: 10),
//           contentRightLineStyles: DSViewStyles(height: 10),
//         ),
//       ));
//     }
//     if (cancelTitle != null) {
//       list.add(DSTouchable(
//         onPress: () {
//           if (cancel != null) {
//             cancel();
//           } else {
//             DSPopup.dismiss();
//           }
//         },
//         styles: DSViewStyles(
//           justifyContent: DSViewStylesJustifyContent.center,
//           alignItems: DSViewStylesAlignItems.center,
//           justifyContentSize: DSViewStylesJustifyContentSize.max,
//           height: 45,
//         ),
//         child: DSTextView(
//           text: cancelTitle,
//           styles: cancelStyles,
//         ),
//       ));
//     } */
//
//     final DSActionSheetStyles _styles = styles ?? DSActionSheetStyles();
//
//     final Widget content = DSView(
//       styles: DSViewStyles(
//           flexDirection: DSViewStylesFlexDirection.column,
//           paddingBottom:
//           MediaQueryData
//               .fromWindow(getx.Get.window)
//               .padding
//               .bottom),
//       children: [
//         if (title != null || closeable)
//           DSView(
//             styles: _styles.getTitleContainerStyles(),
//             children: [
//               DSView(
//                 styles: _styles.getTitleBackgroundStyles(closeable),
//                 children: [
//                   if (title != null)
//                     DSTextView(
//                       text: title,
//                       styles: _styles.getTitleStyles(),
//                     )
//                 ],
//               ),
//               if (closeable)
//                 DSTouchable(
//                   onPress: () {
//                     if (iconClick != null) {
//                       iconClick();
//                     } else {
//                       DSPopup.dismiss();
//                     }
//                   },
//                   child: closeWidget ??
//                       DSIcon(
//                         DSIcons.close,
//                         size: _styles.activeTheme.iconSize,
//                         color: _styles.activeTheme.iconColor,
//                         styles: DSViewStyles(paddingRight: 20, paddingLeft: 10),
//                       ),
//                 )
//             ],
//           ),
//         child ??
//             Container(
//               constraints:
//               BoxConstraints(maxHeight: _styles.activeTheme.maxHeight!),
//               child: MediaQuery.removePadding(
//                 context: getx.Get.context!,
//                 removeTop: true,
//                 removeBottom: true,
//                 child: ListView.builder(
//                   itemCount: (actions ?? []).length,
//                   shrinkWrap: true,
//                   itemBuilder: (context, index) {
//                     return GestureDetector(
//                       onTap: () {
//                         if (select != null && actions![index].disabled!) {
//                           select(index);
//                         }
//                       },
//                       child: DSView(
//                         styles: actions![index]._styles.getContainerStyles(
//                             _styles.activeTheme.borderRadius!,
//                             index,
//                             round,
//                             actions[index].title!,
//                             closeable),
//                         children: [
//                           DSTextView(
//                               text: actions[index].title,
//                               styles: actions[index]
//                                   ._styles
//                                   .getTitleStyles(actions[index].disabled!)),
//                           if (actions[index].description != null)
//                             DSView(
//                               styles: DSViewStyles(
//                                   marginTop: actions[index]
//                                       ._styles
//                                       .activeTheme
//                                       .spacing,
//                                   justifyContentSize:
//                                   DSViewStylesJustifyContentSize.min),
//                               children: [
//                                 DSTextView(
//                                     text: actions[index].description,
//                                     styles: actions[index]
//                                         ._styles
//                                         .getDescriptionStyles(
//                                         actions[index].disabled!)),
//                               ],
//                             )
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ),
//         if (cancelTitle != null)
//           DSView(
//             styles: DSViewStyles(
//                 backgroundColor: Colors.grey[200],
//                 height: 10,
//                 width: MediaQuery
//                     .of(getx.Get.context!)
//                     .size
//                     .width),
//           ),
//         if (cancelTitle != null)
//           DSTouchable(
//             onPress: () {
//               if (cancel != null) {
//                 cancel();
//               } else {
//                 DSPopup.dismiss();
//               }
//             },
//             styles: _styles.getCancelContainerStyles(),
//             child: DSTextView(
//               text: cancelTitle,
//               styles: _styles.getCancelStyles(),
//             ),
//           )
//       ],
//     );
//
//     DSPopup.show(
//         child: content,
//         position: DSPopupPosition.bottom,
//         styles: DSPopupStyles(
//             containerStyles: DSViewStyles(
//                 borderRadius: round ? _styles.activeTheme.borderRadius : 0)),
//         open: open,
//         close: close,
//         overlayClick: overlayClick);
//   }
// }
