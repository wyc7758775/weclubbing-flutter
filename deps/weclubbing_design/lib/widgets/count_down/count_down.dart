import 'dart:async';

import 'package:flutter/material.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

import '../text/text.dart';

part 'count_down_controller.dart';

/// 倒计时
class DSCountdown extends StatefulWidget {
  /// 构造
  const DSCountdown({
    Key? key,
    required this.duration,
    this.controller,
    this.autoStart = true,
    this.textStyle,
    this.onStart,
    this.onChange,
    this.onFinished,
    this.builder,
  }) : super(key: key);

  /// 倒计时时长
  final Duration duration;

  /// 控制器
  final DSCountdownController? controller;

  /// 是否自动开始倒计时
  final bool autoStart;

  /// 文字样式
  final TextStyle? textStyle;

  /// 开始回调
  final VoidCallback? onStart;

  /// 改变回调
  final ValueChanged<int>? onChange;

  /// 完成回调
  final VoidCallback? onFinished;

  /// 渲染子项
  final Widget Function(Duration)? builder;

  @override
  _DSCountdownState createState() => _DSCountdownState();
}

class _DSCountdownState extends State<DSCountdown> with WidgetsBindingObserver {
  late DSCountdownController _controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance!.addObserver(this);
    _initController();
  }

  void _initController() {
    _controller = widget.controller ?? DSCountdownController();
    _controller.milliseconds = widget.duration.inMilliseconds;
    _controller.addListener(() {
      widget.onChange?.call((_controller.value / 1000).toInt());
      if (_controller.value <= 0 || _controller.isFinished) {
        widget.onFinished?.call();
      }
      setState(() {});
    });
    if (widget.autoStart) {
      _controller.isFinished = false;
      _controller.start();
      widget.onStart?.call();
    }
  }

  @override
  void didUpdateWidget(DSCountdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller ||
        oldWidget.duration != widget.duration) {
      if (oldWidget.controller == null) {
        _controller.dispose();
      }
      _initController();
    }
  }

  /// 前后台切换
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    switch (state) {
      case AppLifecycleState.inactive:
      // 后台
        _controller.pauseOnInactive();
        break;
      case AppLifecycleState.paused:
      // 后台
        _controller.pauseOnInactive();
        break;
      case AppLifecycleState.resumed:
      // 前台
        WidgetsBinding.instance!.addPostFrameCallback((timeStamp) {
          _controller.start();
        });
        break;
      case AppLifecycleState.detached:
      // 退出页面
        _controller.pause();
        break;
    }
  }

  @override
  void dispose() {
    super.dispose();
    WidgetsBinding.instance!.removeObserver(this);
    if (widget.controller == null) {
      _controller.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final _value = Duration(milliseconds: _controller.value);
    if (widget.builder != null) {
      return widget.builder!(_value);
    }
    return DSText(
      data: _value.inSeconds.toString(),
      style: widget.textStyle,
    );
  }
}
