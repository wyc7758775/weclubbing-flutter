import 'dart:async';

import 'package:flutter/material.dart';

/// 倒计时控制器
class DSCountdownController extends ValueNotifier<int> {
  /// 构造
  DSCountdownController({
    this.onStart,
    this.onPause,
    this.onReset,
    this.onFinish,
  }) : super(0);

  /// 开始回调
  VoidCallback? onStart;

  /// 暂停回调
  VoidCallback? onPause;

  /// 重新开始回调
  VoidCallback? onReset;

  /// 完成回调
  VoidCallback? onFinish;

  /// 是否完成
  bool isFinished = false;

  /// 计时器间隔
  final Duration _secondInterval = const Duration(seconds: 1);

  /// 计时器
  Timer? _timer;

  /// APP切换后台毫秒数
  DateTime? _inactiveMillisecond;

  /// 缓存上一次值
  int _millisecondsStamp = 0;

  /// 毫秒数中间值
  int _milliseconds = 0;

  /// 毫秒数
  int get milliseconds => _milliseconds;

  /// 毫秒数
  set milliseconds(int newValue) {
    if (_milliseconds != newValue) {
      _milliseconds = newValue;
      _millisecondsStamp = newValue;
      value = newValue;
    }
  }

  /// 销毁
  @override
  void dispose() {
    super.dispose();
    _dispose();
  }

  /// 销毁
  void _dispose() {
    _timer?.cancel();
    _timer = null;
  }

  /// 开始
  void start() {
    /// 已完成时忽略，需要 reset
    if (isFinished) {
      return;
    }

    /// 暂停后开始
    if (value > 0) {
      /// APP回到前台时
      if (_inactiveMillisecond != null) {
        /// 计算中间差值
        final diff =
            DateTime.now().difference(_inactiveMillisecond!).inMilliseconds;
        /// 新的时间
        final newValue = value - diff;
        /// 置空
        _inactiveMillisecond = null;
        /// 若新的时间已过期
        if (newValue <= 0) {
          isFinished = true;
          value = 0;
          if (onFinish != null) {
            onFinish!();
          }
          return;
        }
        value = newValue;
      }
      /// 设置计时器
      _timer = Timer.periodic(
        _secondInterval,
        (Timer timer) {
          /// 是否结束
          if (value <= 0) {
            _dispose();
            isFinished = true;
            value = 0;
            if (onFinish != null) {
              onFinish!();
            }
          } else {
            value = value - _secondInterval.inMilliseconds;
          }
        },
      );
      if (onStart != null) {
        onStart!();
      }
    } else {
      /// 开始
      reset();
    }
  }

  /// 暂停
  void pause() {
    if (_timer != null && onPause != null) {
      onPause!();
    }
    _dispose();
  }

  /// APP处于后台暂停
  void pauseOnInactive() {
    pause();
    _inactiveMillisecond ??= DateTime.now();
  }

  /// 重新开始
  void reset() {
    _dispose();
    isFinished = false;
    _milliseconds = 0;
    milliseconds = _millisecondsStamp;
    _inactiveMillisecond = null;
    start();
    if (onReset != null) {
      onReset!();
    }
  }
}
