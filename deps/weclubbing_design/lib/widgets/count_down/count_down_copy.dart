// import 'dart:async';
//
// import 'package:flutter/material.dart';
//
// /// 倒计时
// class DSCountDown extends StatefulWidget {
//   /// 构造函数
//   DSCountDown({
//     this.time,
//     this.startTime,
//     this.endTime,
//     this.format = "HH:mm:ss",
//     this.autoStart = true,
//     this.fontSize,
//     this.isDarkColor = true,
//     // this.onStart,
//     // this.onPause,
//     // this.onReset,
//     this.onFinish,
//     this.onChange,
//     Key? key,
//   }) : super(key: key) {
//     startTime ??= DateTime.now();
//     endTime ??= startTime!.add(
//       const Duration(
//         hours: 1,
//       ),
//     );
//   }
//
//   /// 倒计时时长
//   Duration? time;
//
//   /// 开始时间
//   DateTime? startTime;
//
//   /// 结束时间
//   DateTime? endTime;
//
//   /// 格式化模板
//   /// 默认模板: HH:mm:ss
//   final String? format;
//
//   /// 是否自动开始倒计时
//   final bool? autoStart;
//
//   /// 字体大小
//   double? fontSize;
//
//   /// 是否是深色模式
//   bool? isDarkColor;
//
//   // /// 开始倒计时
//   // Function()? onStart;
//   //
//   // /// 暂停倒计时
//   // Function()? onPause;
//   //
//   // /// 重设倒计时
//   // Function()? onReset;
//
//   /// 倒计时结束时触发
//   Function()? onFinish;
//
//   /// 倒计时变化时触发
//   Function()? onChange;
//
//   @override
//   DSCountDownState createState() => DSCountDownState();
// }
//
// class DSCountDownState extends State<DSCountDown> {
//   late Timer _timer;
//
//   /// 默认格式化模板
//   String full = 'dd日HH时mm分ss秒';
//
//   ///
//   int currentTimer = 0;
//
//   /// 开始时间
//   DateTime? startTime;
//
//   /// 结束时间
//   DateTime? endTime;
//
//   /// 处理开始事件
//   void handleStart() {
//     if (!_timer.isActive) {
//       startCountDown();
//     }
//   }
//
//   /// 处理暂停事件
//   void handleStop() {
//     _timer.cancel();
//   }
//
//   /// 处理重置事件
//   void handleReset() {
//     currentTimer =
//         widget.time?.inSeconds ?? endTime!.difference(startTime!).inSeconds;
//     setState(() {});
//   }
//
//   ///
//   @override
//   void initState() {
//     super.initState();
//
//     startCountDown();
//   }
//
//   /// 启动倒计时
//   void startCountDown() {
//     if (widget.autoStart!) {
//       _timer = Timer.periodic(
//         const Duration(milliseconds: 1000),
//             (timer) {
//           currentTimer--;
//           if (widget.onChange != null) {
//             widget.onChange!();
//           }
//
//           if (currentTimer == 0) {
//             handleStop();
//             if (widget.onFinish != null) {
//               widget.onFinish!();
//             }
//           }
//
//           setState(() {});
//         },
//       );
//     }
//   }
//
//   /// 销毁
//   @override
//   void dispose() {
//     handleStop();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (endTime != widget.endTime || startTime != widget.startTime) {
//       endTime = widget.endTime;
//       startTime = widget.startTime;
//       currentTimer =
//           widget.time?.inSeconds ?? endTime!.difference(startTime!).inSeconds;
//     }
//
//     return Row(
//       children: formatTime(
//         currentTimer,
//         format: widget.format,
//       ),
//     );
//   }
//
//   /// 将秒数转化成时分秒
//   List<Widget> formatTime(int value, {String? format}) {
//     /// 格式化模板
//     format = format ?? full;
//
//     /// 检索模板
//     final searchFormat = format;
//
//     var secondTime = value; // 秒
//     var minuteTime = 0; // 分
//     var hourTime = 0; // 小时
//     var dayTime = 0; // 天
//     if (format.indexOf("m").toString() != "-1" && secondTime > 60) {
//       //如果秒数大于60，将秒数转换成整数
//       //获取分钟，除以60取整数，得到整数分钟
//       minuteTime = secondTime ~/ 60;
//       //获取秒数，秒数取佘，得到整数秒数
//       secondTime = (secondTime % 60).toInt();
//       //如果分钟大于60，将分钟转换成小时
//       if (format.indexOf("H").toString() != "-1" && minuteTime > 60) {
//         //获取小时，获取分钟除以60，得到整数小时
//         hourTime = minuteTime ~/ 60;
//         //获取小时后取佘的分，获取分钟除以60取佘的分
//         minuteTime = (minuteTime % 60).toInt();
//
//         // 如果小时大于24,装小时转换成天
//         if (format.indexOf("d").toString() != "-1" && hourTime > 24) {
//           // 获取天数
//           dayTime = hourTime ~/ 24;
//
//           hourTime = (hourTime % 24).toInt();
//         }
//       }
//     }
//
//     format = _comFormat(dayTime, format, 'd', 'dd');
//     format = _comFormat(hourTime, format, 'H', 'HH');
//     format = _comFormat(minuteTime, format, 'm', 'mm');
//     // ignore: parameter_assignments
//     format = _comFormat(secondTime, format, 's', 'ss');
//
//     /// 视图列表
//     final List<Widget> viewList = [];
//
//     for (final String str in format.split("")) {
//       if (searchFormat.indexOf(str).toString() == '-1') {
//         viewList.add(
//           Container(
//             // width: 13,
//             // height: 16,
//             margin:
//             widget.isDarkColor! ? const EdgeInsets.only(right: 2) : null,
//             padding: widget.isDarkColor!
//                 ? const EdgeInsets.symmetric(horizontal: 3, vertical: 3)
//                 : null,
//             decoration: BoxDecoration(
//               color: widget.isDarkColor! ? Colors.black : null,
//               borderRadius: BorderRadius.circular(4),
//             ),
//             child: Center(
//               child: Text(
//                 str,
//                 style: TextStyle(
//                   color: widget.isDarkColor! ? Colors.white : null,
//                   fontSize: widget.fontSize != null ? widget.fontSize : null,
//                 ),
//               ),
//             ),
//           ),
//         );
//       } else {
//         viewList.add(
//           Container(
//             // width: 20,
//             // height: 30,
//             // margin: const EdgeInsets.only(right: 2),
//             child: Center(
//               child: Text(
//                 str,
//                 style: TextStyle(
//                   fontSize: widget.fontSize != null ? widget.fontSize : null,
//                 ),
//               ),
//             ),
//           ),
//         );
//       }
//     }
//
//     return viewList;
//   }
//
//   /// com format.
//   String _comFormat(int value, String format, String single, String full) {
//     if (format.contains(single)) {
//       if (format.contains(full)) {
//         // ignore: parameter_assignments
//         format = format.replaceAll(
//           full,
//           value < 10 ? '0$value' : value.toString(),
//         );
//       } else {
//         // ignore: parameter_assignments
//         format = format.replaceAll(
//           single,
//           value.toString(),
//         );
//       }
//     }
//
//     return format;
//   }
// }
