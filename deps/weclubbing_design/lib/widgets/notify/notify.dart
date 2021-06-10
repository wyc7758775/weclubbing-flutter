// import 'dart:ui';
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart' as getx;
//
//
// /// 消息类型
// enum DSNotifyType {
//   /// 主要
//   primary,
//
//   /// 成功
//   success,
//
//   /// 危险
//   danger,
//
//   /// 警告
//   warning,
// }
//
// /// 消息位置
// enum DSNotifyPosition {
//   /// 上
//   top,
//
//   /// 下
//   bottom,
// }
//
// /// 消息通知
// class DSNotify {
//   /// 展示通知
//   static void show({
//     String? message,
//     DSNotifyType? type,
//     DSNotifyPosition? position,
//     int? duration,
//     Color? color,
//     Widget? child,
//     DSNotifyStyles? styles,
//   }) {
//     DSNotifyUtil().show(
//         message ?? "",
//         type ?? DSNotifyType.danger,
//         position ?? DSNotifyPosition.top,
//         duration ?? 2000,
//         color,
//         child,
//         styles);
//   }
// }
//
// /// 消息通知工具类
// class DSNotifyUtil {
//   /// 遮罩层状态类
//   OverlayState? _overlayState;
//
//   /// 遮罩组件
//   OverlayEntry? _overlayEntry;
//
//   /// 通知组件
//   GlobalKey<_DSNotifyViewState> _notifyKey = GlobalKey();
//
//   static final DSNotifyUtil _singleton = DSNotifyUtil._getInstance();
//
//   /// 消失倒计时
//   int milliseconds = 0;
//
//   /// 文字信息
//   String? message;
//
//   /// 通知类型
//   DSNotifyType? type;
//
//   /// 通知位置
//   DSNotifyPosition? position;
//
//   /// 展示时间
//   int? duration;
//
//   /// 自定义颜色
//   Color? color;
//
//   /// 自定义组件
//   Widget? child;
//
//   /// 自定义样式
//   DSNotifyStyles? styles;
//
//   /// 工厂
//   factory DSNotifyUtil() {
//     return _singleton;
//   }
//
//   /// 单例
//   DSNotifyUtil._getInstance() {
//     final GlobalKey<NavigatorState> key = getx.Get.key;
//
//     final NavigatorState state = key.currentState!;
//
//     _overlayState = state.overlay;
//   }
//
//   /// 展示
//   void show(String message, DSNotifyType type, DSNotifyPosition position,
//       int duration, Color? color, Widget? child, DSNotifyStyles? styles) {
//     this.message = message;
//     this.type = type;
//     this.position = position;
//     this.duration = duration;
//     this.color = color;
//     this.styles = styles;
//     this.child = child;
//
//     milliseconds = duration;
//     if (_overlayEntry != null) {
//       update();
//     } else {
//       create();
//     }
//   }
//
//   /// 更新
//   void update() {
//     _overlayEntry!.markNeedsBuild();
//   }
//
//   /// 创建
//   void create() {
//     _overlayEntry = OverlayEntry(builder: (BuildContext context) {
//       return Positioned(
//           left: 0,
//           right: 0,
//           top: position == DSNotifyPosition.top ? 0 : null,
//           bottom: position == DSNotifyPosition.bottom ? 0 : null,
//           child: Material(
//             color: Colors.transparent,
//             child: GestureDetector(
//               onTap: () {
//                 close();
//               },
//               child: DSNotifyView(
//                 key: _notifyKey,
//                 message: message,
//                 type: type,
//                 position: position,
//                 color: color,
//                 styles: styles,
//                 close: () {
//                   dismiss();
//                 },
//                 child: child,
//               ),
//             ),
//           ));
//     });
//
//     _overlayState!.insert(_overlayEntry!);
//     countDown();
//   }
//
//   /// 调用关闭动画
//   void close() {
//     _notifyKey.currentState!.close();
//   }
//
//   /// 关闭
//   Future<Null> dismiss() async {
//     if (_overlayEntry != null && _overlayState != null) {
//       _overlayEntry!.remove();
//       _overlayEntry = null;
//
//       message = null;
//       type = null;
//       position = null;
//       duration = null;
//       color = null;
//       child = null;
//     }
//   }
//
//   ///倒计时消失
//   void countDown() {
//     Future.delayed(const Duration(seconds: 1), () {
//       milliseconds -= 1000;
//
//       if (milliseconds == 0) {
//         close();
//       } else {
//         countDown();
//       }
//     });
//   }
// }
//
// /// 通知组件
// class DSNotifyView extends StatefulWidget {
//   ///
//   const DSNotifyView({
//     Key? key,
//     this.close,
//     this.position,
//     this.message,
//     this.type,
//     this.color,
//     this.child,
//     this.styles,
//   }) : super(key: key);
//
//   /// 动画播放完毕回调
//   final Function? close;
//
//   /// 显示位置
//   final DSNotifyPosition? position;
//
//   /// 消息文字
//   final String? message;
//
//   /// 消息类型
//   final DSNotifyType? type;
//
//   /// 背景颜色
//   final Color? color;
//
//   /// 自定义组件
//   final Widget? child;
//
//   /// 通知样式
//   final DSNotifyStyles? styles;
//
//   DSNotifyStyles get _styles => styles ?? DSNotifyStyles();
//
//   @override
//   _DSNotifyViewState createState() => _DSNotifyViewState();
// }
//
// class _DSNotifyViewState extends State<DSNotifyView>
//     with SingleTickerProviderStateMixin {
//   AnimationController? controller;
//   Animation<double>? animation;
//   Animation<Offset>? animation1;
//   Animation<double>? curve;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     controller = AnimationController(
//         duration: const Duration(milliseconds: 300), vsync: this);
//
//     curve = CurvedAnimation(parent: controller!, curve: Curves.ease);
//
//     animation = Tween(begin: 0.0, end: 1.0).animate(curve!)
//       ..addListener(() {
//         setState(() {});
//       });
//
//     if (widget.position! == DSNotifyPosition.top) {
//       animation1 = Tween(begin: const Offset(0, -1), end: const Offset(0, 0))
//           .animate(curve!);
//     } else {
//       animation1 = Tween(begin: const Offset(0, 1), end: const Offset(0, 0))
//           .animate(curve!);
//     }
//
//     controller!.addStatusListener((status) {
//       if (status == AnimationStatus.dismissed) {
//         if (widget.close != null) {
//           widget.close!();
//         }
//       }
//     });
//
//     controller!.forward();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedOpacity(
//       opacity: animation!.value,
//       duration: const Duration(microseconds: 300),
//       child: SlideTransition(
//         position: animation1!,
//         child: DSView(
//           styles: widget._styles.getContainerStyles(
//               MediaQuery.of(context).size.width,
//               MediaQueryData.fromWindow(window).padding.top,
//               MediaQueryData.fromWindow(window).padding.bottom,
//               widget.position!,
//               widget.type!,
//               widget.color),
//           children: [
//             widget.child ??
//                 DSTextView(
//                   text: widget.message,
//                   styles: widget._styles.getLabelStyles(),
//                 )
//           ],
//         ),
//       ),
//     );
//   }
//
//   void close() {
//     controller!.reverse();
//   }
// }
