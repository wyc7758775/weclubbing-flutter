import 'dart:math';

import 'package:flutter/material.dart';

/// 交错起伏
class StaggeredItemPage extends StatefulWidget {
  /// 构造函数
  const StaggeredItemPage({
    Key? key,
    this.interval = 1,
    this.height = 6,
    this.width = 1,
    this.color = Colors.white,
  }) : super(key: key);

  /// 线与线之间的间隔
  final double? interval;

  /// 线的高度
  final double? height;

  /// 线的宽度
  final double? width;

  /// 线的颜色
  final Color? color;

  @override
  _StaggeredItemPageState createState() => _StaggeredItemPageState();
}

class _StaggeredItemPageState extends State<StaggeredItemPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  late Animation<double> _animation1;
  late Animation<double> _animation2;

  @override
  void initState() {
    super.initState();

    _animationController =
        AnimationController(duration: const Duration(seconds: 1), vsync: this)
          ..addListener(() {
            setState(() {});
          })
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              _animationController.reverse();
            } else if (status == AnimationStatus.dismissed) {
              _animationController.forward();
            }
          })
          ..forward();

    _animation = Tween(begin: 0.0, end: widget.height! * 0.67).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5),
      ),
    );

    _animation1 = Tween(begin: 0.0, end: widget.height).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.7),
      ),
    );

    _animation2 = Tween(begin: 0.0, end: widget.height! * 0.83).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.3, 0.9),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      alignment: Alignment.bottomCenter,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: widget.width,
            height: _animation.value,
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(1),
            ),
            // child: child,
          ),
          SizedBox(
            width: widget.interval,
          ),
          Container(
            width: widget.width,
            height: _animation1.value,
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(1),
            ),
            // child: child,
          ),
          SizedBox(
            width: widget.interval,
          ),
          Container(
            width: widget.width,
            height: _animation2.value,
            // height: 6,
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(1),
            ),
            // child: child,
          ),
          SizedBox(
            width: widget.interval,
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
