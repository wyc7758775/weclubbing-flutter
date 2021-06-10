// import 'package:flutter/material.dart';
// import 'package:get/get.dart' as getx;
//
// import 'toast_styles.dart';
// import '../view/view_styles_types.dart';
//
// ///toast对齐方式
// enum DSToastAlign {
//   ///上
//   top,
//
//   ///中
//   center,
//
//   ///下
//   bottom
// }
//
// enum DSToastTime {
//   ///短
//   short,
//
//   ///长
//   long
// }
//
// class DSToast {
//   ///文字提示
//   static void showmessage(String message,
//       {DSToastTime? duration,
//       DSToastAlign? gravity,
//       bool? through,
//       bool? cancel,
//       DSToastStyles? styles}) {
//     DSToastView().createView(
//         message: message,
//         duration: duration,
//         gravity: gravity,
//         through: through,
//         cancel: cancel,
//         styles: styles,
//         showLoading: false);
//   }
//
//   ///加载提示
//   static void showLoading(
//       {String? message,
//       DSToastTime? duration,
//       DSToastAlign? gravity,
//       bool? through,
//       bool? cancel,
//       DSToastStyles? styles}) {
//     DSToastView().createView(
//         message: message ?? "加载中...",
//         duration: duration,
//         gravity: gravity,
//         through: through,
//         cancel: cancel,
//         styles: styles,
//         showLoading: true);
//   }
//
//   ///成功提示
//   static void showSuccess(
//       {String? message,
//       DSToastTime? duration,
//       DSToastAlign? gravity,
//       bool? through,
//       bool? cancel,
//       DSToastStyles? styles}) {
//     DSToastView().createView(
//       message: message ?? "",
//       duration: duration,
//       gravity: gravity,
//       through: through,
//       cancel: cancel,
//       styles: styles,
//       icon: DSIcons.success,
//     );
//   }
//
//   ///失败提示
//   static void showFail(
//       {String? message,
//       DSToastTime? duration,
//       DSToastAlign? gravity,
//       bool? through,
//       bool? cancel,
//       DSToastStyles? styles}) {
//     DSToastView().createView(
//       message: message ?? "",
//       duration: duration,
//       gravity: gravity,
//       through: through,
//       cancel: cancel,
//       styles: styles,
//       icon: DSIcons.fail,
//     );
//   }
//
//   ///自定义图片
//   static void showImage(Image image,
//       {String? message,
//       DSToastTime? duration,
//       DSToastAlign? gravity,
//       bool? through,
//       bool? cancel,
//       DSToastStyles? styles}) {
//     DSToastView().createView(
//       message: message ?? "",
//       duration: duration,
//       gravity: gravity,
//       through: through,
//       cancel: cancel,
//       styles: styles,
//       widget: image,
//     );
//   }
//
//   ///自定义图标
//   static void showIcon(IconData icon,
//       {String? message,
//       DSToastTime? duration,
//       DSToastAlign? gravity,
//       bool? through,
//       bool? cancel,
//       DSToastStyles? styles}) {
//     DSToastView().createView(
//       message: message ?? "",
//       duration: duration,
//       gravity: gravity,
//       through: through,
//       cancel: cancel,
//       styles: styles,
//       icon: icon,
//     );
//   }
//
//   ///自定义组件
//   static void showWidget(Widget widget,
//       {String? message,
//       DSToastTime? duration,
//       DSToastAlign? gravity,
//       bool? through,
//       bool? cancel,
//       DSToastStyles? styles}) {
//     DSToastView().createView(
//       message: message ?? "",
//       duration: duration,
//       gravity: gravity,
//       through: through,
//       cancel: cancel,
//       styles: styles,
//       widget: widget,
//     );
//   }
// }
//
// ///
// class DSToastView {
//   static final DSToastView _singleton = DSToastView._getInstance();
//
//   ///
//   factory DSToastView() {
//     return _singleton;
//   }
//
//   DSToastView._getInstance() {
//     final GlobalKey<NavigatorState> key = getx.Get.key;
//
//     final NavigatorState state = key.currentState!;
//
//     overlayState = state.overlay;
//   }
//
//   OverlayState? overlayState;
//   OverlayEntry? _overlayEntry;
//
//   bool _showing = false;
//   int milliseconds = 0;
//   BuildContext? mContext;
//   String? message;
//   DSToastTime? duration;
//   DSToastAlign? gravity;
//   Widget? widget;
//   IconData? icon;
//   bool? showLoading;
//   bool? through;
//   bool? cancel;
//   DSToastStyles? styles;
//
//   Future<bool> _willPop() async {
//     _overlayEntry!.remove();
//     _overlayEntry = null;
//     return true;
//   }
//
//   void createView(
//       {String? message,
//       DSToastTime? duration,
//       DSToastAlign? gravity,
//       Widget? widget,
//       IconData? icon,
//       bool? showLoading,
//       bool? through,
//       bool? cancel,
//       DSToastStyles? styles}) async {
//     this.message = message;
//     this.duration = duration;
//     this.gravity = gravity;
//     this.widget = widget;
//     this.icon = icon;
//     this.showLoading = showLoading;
//     this.through = through;
//     this.cancel = cancel;
//     this.styles = styles;
//
//     if (_overlayEntry != null) {
//       update();
//     } else {
//       showToast();
//     }
//   }
//
//   void update() {
//     milliseconds = duration == DSToastTime.short ? 2 * 1000 : 5 * 1000;
//     _overlayEntry!.markNeedsBuild();
//   }
//
//   void showToast() {
//     gravity = gravity ?? DSToastAlign.center;
//
//     duration = duration ?? DSToastTime.short;
//
//     milliseconds = duration == DSToastTime.short ? 2 * 1000 : 5 * 1000;
//
//     _showing = true;
//
//     _overlayEntry = OverlayEntry(builder: (BuildContext context) {
//       mContext = context;
//
//       Widget temp = GestureDetector(
//         onTap: () {
//           if (cancel ?? true) {
//             _showing = false;
//             _overlayEntry!.markNeedsBuild();
//           }
//         },
//         child: getContent(
//             message: message,
//             widget: widget,
//             icon: icon,
//             showLoading: showLoading,
//             styles: styles),
//       );
//
//       if (through ?? true) {
//         return DSToastWidget(
//             widget: WillPopScope(
//               onWillPop: _willPop,
//               child: temp,
//             ),
//             gravity: gravity ?? DSToastAlign.center);
//       } else {
//         return DSToastWidget(
//             widget: WillPopScope(
//               onWillPop: _willPop,
//               child: Material(
//                 color: Colors.transparent,
//                 child: temp,
//               ),
//             ),
//             gravity: gravity ?? DSToastAlign.center);
//       }
//     });
//
//     overlayState!.insert(_overlayEntry!);
//
//     countDown();
//   }
//
//   Widget getContent(
//       {String? message,
//       Widget? widget,
//       IconData? icon,
//       bool? showLoading,
//       DSToastStyles? styles}) {
//     final DSToastStyles _styles = styles ?? DSToastStyles();
//
//     final bool showIcon =
//         icon != null || widget != null || (showLoading ?? false);
//
//     return Container(
//         alignment: Alignment.center,
//         width: MediaQuery.of(mContext!).size.width,
//         child: AnimatedOpacity(
//           opacity: _showing ? 1.0 : 0.0,
//           duration: _showing
//               ? const Duration(milliseconds: 100)
//               : const Duration(milliseconds: 400),
//           onEnd: () {
//             dismiss();
//           },
//           child: DSView(
//             styles: _styles.getContainerStyles(showIcon),
//             children: [
//               DSView(
//                 styles: DSViewStyles(
//                     marginBottom:
//                         (showIcon && (message ?? "").isNotEmpty) ? 20 : 0,
//                     flexDirection: DSViewStylesFlexDirection.column,
//                     justifyContentSize: DSViewStylesJustifyContentSize.min),
//                 children: [
//                   if (showLoading ?? false)
//                     CircularProgressIndicator(
//                       valueColor: AlwaysStoppedAnimation<Color>(
//                           _styles.activeTheme.progressColor!),
//                       strokeWidth: _styles.activeTheme.progressWidth!,
//                     ),
//                   if (icon != null && showIcon)
//                     DSIcon(
//                       icon,
//                       size: _styles.activeTheme.iconSize,
//                       color: _styles.activeTheme.iconColor,
//                     ),
//                   if (widget != null) widget
//                 ],
//               ),
//               if ((message ?? "").isNotEmpty)
//                 DSTextView(
//                   text: message,
//                   styles: _styles.getLabelStyles(),
//                 ),
//             ],
//           ),
//         ));
//   }
//
//   Future<Null> dismiss() async {
//     if (_overlayEntry != null && overlayState != null) {
//       _overlayEntry!.remove();
//       _overlayEntry = null;
//       message = null;
//       duration = null;
//       gravity = null;
//       widget = null;
//       icon = null;
//       showLoading = null;
//       through = null;
//       cancel = null;
//       styles = null;
//       mContext = null;
//     }
//   }
//
//   ///倒计时消失
//   void countDown() {
//     Future.delayed(Duration(seconds: 1), () {
//       milliseconds -= 1000;
//
//       if (milliseconds == 0) {
//         _showing = false;
//         _overlayEntry!.markNeedsBuild();
//       } else {
//         countDown();
//       }
//     });
//   }
// }
//
// ///
// class DSToastWidget extends StatelessWidget {
//   ///
//   DSToastWidget({
//     Key? key,
//     required this.widget,
//     required this.gravity,
//   }) : super(key: key);
//
//   final Widget widget;
//   final DSToastAlign gravity;
//
//   @override
//   Widget build(BuildContext context) {
//     return Positioned(
//         top: gravity == DSToastAlign.top
//             ? MediaQuery.of(context).viewInsets.top + 50
//             : null,
//         bottom: gravity == DSToastAlign.bottom
//             ? MediaQuery.of(context).viewInsets.bottom + 50
//             : null,
//         child: widget);
//   }
// }
