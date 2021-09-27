// // 翻转部件
// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:weclubbing_design/widgets/count_down/pannel.dart';
//
// class FlipWidget extends StatefulWidget {
//   FlipWidget({
//     Key? key,
//     required this.time,
//   }) : super(key: key);
//
//   int time;
//
//   @override
//   State<StatefulWidget> createState() {
//     return _FlipWidgetState();
//   }
// }
//
// class _FlipWidgetState extends State<FlipWidget>
//     with SingleTickerProviderStateMixin {
//   // 动画总控制器
//   late AnimationController _controller;
//   // 上数字 动画
//   late Animation<double> _upAnimation;
//   // 下数字 动画
//   late Animation<double> _downAnimation;
//
//   // 当前数值
//   int _currentIndex = 0;
//   // 下一个数值
//   int _nextIndex = 0;
//
//   @override
//   void initState() {
//     // 5 秒动画，利用 reset、forward 重复执行
//     _controller = AnimationController(
//       duration: Duration(seconds: 1),
//       vsync: this,
//     );
//
//     // 上数字动画
//     // controller总动画比例为 0~1，Interval 参数为该比例。
//     // 控制在 0.0~0.5。
//     _upAnimation = Tween(
//       begin: 0.0,
//       end: pi / 2,
//     ).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: Interval(0.0, 0.5),
//       ),
//     );
//     // 下数字动画
//     // controller总动画比例为 0~1，Interval 参数为该比例。
//     // 控制在 0.51~1。
//     _downAnimation = Tween(
//       begin: 0.0,
//       end: pi / 2,
//     ).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: Interval(0.51, 1),
//       ),
//     );
//     // 手动进行 setState，否则动画不执行。
//     // 你可以使用 AnimatedContainer 等部件替代
//     _controller.addListener(() {
//       setState(() {});
//     });
//
//     // // 动画完成时，添加数字检测，实现动画
//     // _controller.addStatusListener((status) {
//     //   if (status == AnimationStatus.completed) {
//     //     _nextIndex = _currentIndex - 1;
//     //
//     //     _controller.dispose();
//     //
//     //     setState(() {});
//     //   }
//     // });
//     // 默认开启动画，也使用 press 效果触发。
//     _controller.forward();
//
//     super.initState();
//   }
//
//   // ClipRect 做比例切割，形成图片效果
//   Widget _makeUpper(int number) {
//     return ClipRect(
//       child: Align(
//         alignment: Alignment.topCenter,
//         heightFactor: 0.5,
//         child: Pannel(number.toString()),
//       ),
//     );
//   }
//
//   Widget _makeLower(int number) {
//     return ClipRect(
//       child: Align(
//         alignment: Alignment.bottomCenter,
//         heightFactor: 0.5,
//         child: Pannel(number.toString()),
//       ),
//     );
//   }
//
//   // 默认隐藏
//   Widget uppeer1() {
//     return _makeUpper(_nextIndex);
//   }
//
//   // 默认展示
//   Widget upper2() {
//     return Transform(
//       alignment: Alignment.bottomCenter,
//       transform: Matrix4.identity()
//         ..setEntry(3, 2, 0.002)
//         ..rotateX(_upAnimation.value),
//       child: _makeUpper(_currentIndex),
//     );
//   }
//
//   // 默认展示
//   Widget lower1() {
//     return _makeLower(_currentIndex);
//   }
//
//   // 默认隐藏，角度是垂直于屏幕的，实现下翻效果。
//   Widget lower2() {
//     return Transform(
//       alignment: Alignment.topCenter,
//       transform: Matrix4.identity()
//         ..setEntry(3, 2, 0.002)
//         ..rotateX(pi / 2 * 3)
//         ..rotateX(_downAnimation.value),
//       child: _makeLower(_nextIndex),
//     );
//   }
//
//   // Stack 堆栈效果
//   @override
//   Widget build(BuildContext context) {
//     if (_currentIndex == 0) {
//       _currentIndex = widget.time;
//     }
//
//     if (_nextIndex == 0) {
//       _nextIndex = _currentIndex - 1;
//     }
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: <Widget>[
//         Stack(
//           children: <Widget>[
//             uppeer1(),
//             upper2(),
//           ],
//         ),
//         Container(
//           width: 200.0,
//           height: 2.0,
//           color: Colors.white,
//         ),
//         Stack(
//           children: <Widget>[
//             lower1(),
//             lower2(),
//           ],
//         ),
//       ],
//     );
//   }
// }
