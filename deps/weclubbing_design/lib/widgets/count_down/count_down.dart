// import 'package:flutter/material.dart';
//
//
//
// import 'package:weclubbing/commons/helpers/helpers.dart';
//
// /// 倒计时
// class DSCountdown extends StatefulWidget {
//   /// 构造
//   const DSCountdown({
//     Key? key,
//     required this.time,
//     this.controller,
//     this.format = "HH:mm:ss",
//     this.autoStart = true,
//     this.renderWidget,
//     this.theme,
//     this.styles,
//   }) : super(key: key);
//
//   /// 倒计时时长
//   final Duration time;
//
//   /// 控制器
//   final DSCountdownController? controller;
//
//   /// 时间格式
//   final String format;
//
//   /// 是否自动开始倒计时
//   final bool autoStart;
//
//   /// 渲染子项
//   final Widget Function(DateTime)? renderWidget;
//
//   /// 自定义主题
//   final DSCountDownTheme? theme;
//
//   /// 自定义样式
//   final DSCountDownStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSCountDownStyles get _styles => styles ?? DSCountDownStyles(theme: theme);
//
//   @override
//   _DSCountdownState createState() => _DSCountdownState();
// }
//
// class _DSCountdownState extends State<DSCountdown> with WidgetsBindingObserver {
//   late DSCountdownController _controller;
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance!.addObserver(this);
//     _initController();
//   }
//
//   void _initController() {
//     _controller = widget.controller ?? DSCountdownController();
//     _controller.milliseconds = widget.time.inMilliseconds;
//     _controller.addListener(() {
//       setState(() {});
//     });
//     if (widget.autoStart) {
//       _controller.isFinished = false;
//       _controller.start();
//     }
//   }
//
//   @override
//   void didUpdateWidget(DSCountdown oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.controller != widget.controller ||
//         oldWidget.time != widget.time) {
//       if (oldWidget.controller == null) {
//         _controller.dispose();
//       }
//       _initController();
//     }
//   }
//
//   /// 前后台切换
//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     super.didChangeAppLifecycleState(state);
//     switch (state) {
//       case AppLifecycleState.inactive:
//         // 后台
//         _controller.pauseOnInactive();
//         break;
//       case AppLifecycleState.paused:
//         // 后台
//         _controller.pauseOnInactive();
//         break;
//       case AppLifecycleState.resumed:
//         // 前台
//         WidgetsBinding.instance!.addPostFrameCallback((timeStamp) {
//           _controller.start();
//         });
//         break;
//       case AppLifecycleState.detached:
//         // 退出页面
//         _controller.pause();
//         break;
//     }
//   }
//
//   @override
//   void dispose() {
//     super.dispose();
//     WidgetsBinding.instance!.removeObserver(this);
//     if (widget.controller == null) {
//       _controller.dispose();
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final value = DateTime(0, 0, 0, 0, 0, 0, _controller.value);
//     if (widget.renderWidget != null) {
//       return widget.renderWidget!(value);
//     }
//     return DSTextView(
//       text: value.format(format: widget.format),
//       styles: widget._styles.getTextStyles(),
//     );
//   }
// }
