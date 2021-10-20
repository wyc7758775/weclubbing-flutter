import 'dart:math';

import 'package:flutter/material.dart';

/// create by 韦斌 on 2021/9/29 19:18
/// 说明: 旋转主体
class TranslateContainerPage extends StatefulWidget {
  /// 构造函数
  TranslateContainerPage({
    required this.frontView,
    required this.backView,
    this.isTranslate = false,
    this.callback,
    Key? key,
  }) : super(key: key);

  /// 正面
  final Widget frontView;

  /// 反面
  final Widget backView;

  /// 是否翻转
  final bool isTranslate;

  /// 回调函数
  Function(bool isTranslate)? callback;

  @override
  _TranslateContainerPageState createState() => _TranslateContainerPageState();
}

class _TranslateContainerPageState extends State<TranslateContainerPage>
    with SingleTickerProviderStateMixin {
  /// 动画控制器
  late AnimationController _animationController;

  /// 正面动画
  late Animation<double> _animation;

  /// 背面动画
  late Animation<double> _animation1;

  /// 是否是正面
  bool isBack = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..addListener(() {
        setState(() {});
      });

    _animation = Tween(begin: 0.0, end: pi / 2).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5),
      ),
    );

    _animation1 = Tween(begin: -pi / 2, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.5, 1.0),
      ),
    );
  }

  @override
  void didUpdateWidget(TranslateContainerPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isTranslate != oldWidget.isTranslate) {
      _animationController.stop();
      if (widget.isTranslate) {
        _animationController.reverse();
      } else {
        _animationController.forward();
      }
      if (widget.callback != null) {
        widget.callback!(!widget.isTranslate);
      }
    }
  }

  /// 变换模板
  Widget transformMethodView({double? animation, Widget? widget}) {
    return Transform(
      transform: Matrix4.identity()..rotateY(animation ?? 0.0),
      alignment: FractionalOffset.center,
      child: widget,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        transformMethodView(
          animation: _animation.value,
          widget: widget.frontView,
        ),
        transformMethodView(
          animation: _animation1.value,
          widget: widget.backView,
        ),
      ],
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
