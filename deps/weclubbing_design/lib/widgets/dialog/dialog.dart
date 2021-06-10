// import 'package:flutter/material.dart';
// import 'package:get/get.dart' as getx;
// import 'dialog_styles.dart';
//
//
//
// ///对话框
// class DSDialog {
//   /// 弹出框
//   static void showMessage({
//     String? title,
//     required String? message,
//     String? cancelTitle,
//     String? confirmTitle,
//     DSDialogStyles? styles,
//     Function? onCancel,
//     Function? confirm,
//     Widget? confirmWidget,
//   }) {
//     showDialog<dynamic>(
//         context: getx.Get.context!,
//         builder: (context) {
//           return DSDialogView(
//               title: title,
//               message: message,
//               cancelTitle: cancelTitle,
//               confirmTitle: confirmTitle,
//               styles: styles,
//               onCancel: onCancel,
//               confirm: confirm,
//               confirmWidget: confirmWidget);
//         });
//   }
//
//   /// 弹出确认框
//   static void showConfirm({
//     String? title,
//     required String? message,
//     String? cancelTitle,
//     String? confirmTitle,
//     DSDialogStyles? styles,
//     Function? onCancel,
//     Function? confirm,
//     Function? cancel,
//     Widget? confirmWidget,
//     Widget? cancelWidget,
//   }) {
//     showDialog<dynamic>(
//         context: getx.Get.context!,
//         builder: (context) {
//           return DSDialogView(
//             title: title,
//             message: message,
//             cancelTitle: cancelTitle,
//             confirmTitle: confirmTitle,
//             styles: styles,
//             onCancel: onCancel,
//             confirm: confirm,
//             cancel: cancel,
//             isConfirm: true,
//             confirmWidget: confirmWidget,
//             cancelWidget: cancelWidget,
//           );
//         });
//   }
//
//   /// 弹出确认框
//   static void showView({
//     String? cancelTitle,
//     String? confirmTitle,
//     DSDialogStyles? styles,
//     Function? onCancel,
//     Function? confirm,
//     Function? cancel,
//     Widget? confirmWidget,
//     Widget? cancelWidget,
//     Widget? child,
//   }) {
//     showDialog<dynamic>(
//         context: getx.Get.context!,
//         builder: (context) {
//           return DSDialogView(
//             cancelTitle: cancelTitle,
//             confirmTitle: confirmTitle,
//             styles: styles,
//             onCancel: onCancel,
//             confirm: confirm,
//             cancel: cancel,
//             isConfirm: true,
//             confirmWidget: confirmWidget,
//             cancelWidget: cancelWidget,
//             child: child,
//           );
//         });
//   }
//
//   static void dismiss() {
//     Navigator.pop(getx.Get.context!);
//   }
// }
//
// /// dialog 弹出框
// class DSDialogView extends StatefulWidget {
//   /// 子组件
//   Widget? child;
//
//   /// 内容文字
//   String? message;
//
//   /// 标题
//   String? title;
//
//   /// 点遮罩层点击取消
//   bool cancelOutsize;
//
//   /// 点击左按钮
//   Function? cancel;
//
//   /// 点击右按钮
//   Function? confirm;
//
//   /// 关闭时回调
//   Function? onCancel;
//
//   /// 左按钮文字
//   String? cancelTitle;
//
//   /// 右按钮文字
//   String? confirmTitle;
//
//   /// 弹出窗样式
//   DSDialogStyles? styles;
//
//   /// 是否确认对话框
//   bool isConfirm;
//
//   ///自定义确认按钮
//   Widget? confirmWidget;
//
//   ///自定义取消按钮
//   Widget? cancelWidget;
//
//   DSDialogStyles get _styles => styles ?? DSDialogStyles();
//
//   /// 弹出框UI
//   DSDialogView(
//       {Key? key,
//       this.child,
//       this.message,
//       this.title,
//       this.cancelOutsize = true,
//       this.confirm,
//       this.cancel,
//       this.onCancel,
//       this.styles,
//       this.isConfirm = false,
//       this.cancelTitle,
//       this.confirmTitle,
//       this.confirmWidget,
//       this.cancelWidget})
//       : super(key: key);
//
//   @override
//   _DSDialogViewState createState() => _DSDialogViewState();
// }
//
// class _DSDialogViewState extends State<DSDialogView>
//     with SingleTickerProviderStateMixin {
//   AnimationController? controller;
//   Animation<double>? animation;
//   Animation<double>? curve;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     controller = AnimationController(
//         duration: const Duration(milliseconds: 200), vsync: this);
//
//     curve = CurvedAnimation(parent: controller!, curve: Curves.ease);
//
//     animation = Tween(begin: 0.0, end: 1.0).animate(curve!)
//       ..addListener(() {
//         setState(() {});
//       });
//
//     controller!.addStatusListener((status) {
//       if (status == AnimationStatus.dismissed) {
//         close();
//       }
//     });
//
//     controller!.forward();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: _willPop,
//       child: Material(
//         //创建透明层
//         type: MaterialType.transparency, //透明类型
//         child: GestureDetector(
//           onTap: () {
//             if (widget.cancelOutsize) {
//               dismiss();
//             }
//           },
//           child: DSView(
//             styles: DSViewStyles(
//                 flexDirection: DSViewStylesFlexDirection.column,
//                 justifyContent: DSViewStylesJustifyContent.center,
//                 alignItems: DSViewStylesAlignItems.center,
//                 backgroundColor: const Color(0x50000000)),
//             children: [
//               GestureDetector(
//                 onTap: () {},
//                 child: ScaleTransition(
//                   scale: animation!,
//                   alignment: Alignment.center,
//                   child: AnimatedOpacity(
//                     duration: const Duration(microseconds: 200),
//                     opacity: animation!.value,
//                     child: DSView(
//                       styles: widget._styles.getContainerStyles(),
//                       children: [
//                         widget.child ??
//                             DSView(
//                               styles: DSViewStyles(
//                                   flexDirection:
//                                       DSViewStylesFlexDirection.column,
//                                   padding: 20),
//                               children: [
//                                 if (widget.title != null)
//                                   DSView(
//                                     styles: DSViewStyles(
//                                         justifyContent:
//                                             DSViewStylesJustifyContent.center,
//                                         height: 45),
//                                     children: [
//                                       DSTextView(
//                                         text: widget.title,
//                                         styles: widget._styles.getTitleStyles(),
//                                       )
//                                     ],
//                                   ),
//                                 DSView(
//                                   styles: DSViewStyles(
//                                       justifyContent:
//                                           DSViewStylesJustifyContent.center,
//                                       flexWrap: DSViewStylesFlexWrap.wrap,
//                                       paddingVertical: 5),
//                                   children: [
//                                     DSTextView(
//                                       text: widget.message,
//                                       styles: widget._styles.getMessageStyles(),
//                                     )
//                                   ],
//                                 ),
//                               ],
//                             ),
//                         if (widget.isConfirm) getConfirm() else getAction()
//                       ],
//                     ),
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Future<bool> _willPop() async {
//     dismiss();
//     return true;
//   }
//
//   void dismiss() {
//     controller!.reverse();
//   }
//
//   void close() {
//     Navigator.pop(context);
//     if (widget.onCancel != null) {
//       widget.onCancel!();
//     }
//   }
//
//   Widget getAction() {
//     return DSTouchable(
//       onPress: () {
//         if (widget.confirm != null) {
//           widget.confirm!();
//         } else {
//           dismiss();
//         }
//       },
//       child: DSView(
//         styles: DSViewStyles(
//             height: 50,
//             justifyContent: DSViewStylesJustifyContent.center,
//             alignItems: DSViewStylesAlignItems.center,
//             justifyContentSize: DSViewStylesJustifyContentSize.max,
//             flex: 1),
//         children: [
//           DSView(
//             styles: DSViewStyles(
//               flex: 1,
//               borderTopWidth: widget.confirmWidget == null ? 1 : null,
//               borderColor: Colors.grey[200],
//               height: 50,
//               justifyContent: DSViewStylesJustifyContent.center,
//               alignItems: DSViewStylesAlignItems.center,
//               justifyContentSize: DSViewStylesJustifyContentSize.max,
//             ),
//             children: [
//               widget.confirmWidget ??
//                   DSTextView(
//                     text: widget.confirmTitle ?? "确认",
//                     styles: widget._styles.getConfirmStyles(),
//                   )
//             ],
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget getConfirm() {
//     return DSView(
//       styles: DSViewStyles(
//           height: 50,
//           borderColor: Colors.grey[200],
//           borderTopWidth: 1,
//           alignItems: DSViewStylesAlignItems.center),
//       children: [
//         Expanded(
//           child: DSTouchable(
//             styles:
//                 DSViewStyles(justifyContent: DSViewStylesJustifyContent.center),
//             onPress: () {
//               if (widget.cancel != null) {
//                 widget.cancel!();
//               } else {
//                 dismiss();
//               }
//             },
//             child: widget.cancelWidget ??
//                 DSTextView(
//                   text: widget.cancelTitle ?? "取消",
//                   styles: widget._styles.getCancelStyles(),
//                 ),
//           ),
//         ),
//         DSView(
//           styles: DSViewStyles(
//               width: 1, backgroundColor: Colors.grey[200], height: 50),
//         ),
//         Expanded(
//           child: DSTouchable(
//             styles:
//                 DSViewStyles(justifyContent: DSViewStylesJustifyContent.center),
//             onPress: () {
//               if (widget.confirm != null) {
//                 widget.confirm!();
//               } else {
//                 dismiss();
//               }
//             },
//             child: widget.confirmWidget ??
//                 DSTextView(
//                   text: widget.confirmTitle ?? "确认",
//                   styles: widget._styles.getConfirmStyles(),
//                 ),
//           ),
//         )
//       ],
//     );
//   }
// }
