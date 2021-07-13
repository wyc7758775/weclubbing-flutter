import 'dart:math';

import 'package:flutter/material.dart';

/// 交错起伏
class StaggeredItemPage extends StatefulWidget {
  /// 构造函数
  const StaggeredItemPage({Key? key}) : super(key: key);

  @override
  _StaggeredItemPageState createState() => _StaggeredItemPageState();
}

class _StaggeredItemPageState extends State<StaggeredItemPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
        duration: const Duration(milliseconds: 300), vsync: this)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _animationController.reverse();
        } else if (status == AnimationStatus.dismissed) {
          _animationController.forward();
        }
      });
    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AnimatedBuilder(
          animation: Tween(begin: 0.0, end: 0.0).animate(_animationController),
          builder: (context, child) {
            return Container(
              width: 2,
              height: Tween(begin: 0.0, end: 5.0)
                  .animate(_animationController)
                  .value,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(1),
              ),
              // child: child,
            );
          },
        ),
        AnimatedBuilder(
          animation: Tween(begin: 0.0, end: 0.0).animate(_animationController),
          builder: (context, child) {
            return Container(
              width: 2,
              margin: const EdgeInsets.symmetric(
                horizontal: 1,
              ),
              height: Tween(begin: 0.0, end: 6.0)
                  .animate(_animationController)
                  .value,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(1),
              ),
              // child: child,
            );
          },
        ),
        AnimatedBuilder(
          animation: Tween(begin: 0.0, end: 0.0).animate(_animationController),
          builder: (context, child) {
            return Container(
              width: 2,
              height: Tween(begin: 0.0, end: 4.0)
                  .animate(_animationController)
                  .value,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(1),
              ),
              // child: child,
            );
          },
        ),
      ],
    );
  }

  @override
  void dispose() {
    super.dispose();
    _animationController.dispose();
  }
}
