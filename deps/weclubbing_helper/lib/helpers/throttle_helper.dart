part of '../weclubbing_helper.dart';

/// 节流
/// 在一段时间内连续触发事件只执行一次
class ThrottleHelper {
  /// 单例
  static ThrottleHelper? _instance;

  /// 单例
  factory ThrottleHelper() {
    _instance ??= ThrottleHelper._();
    return _instance!;
  }

  /// 构造
  ThrottleHelper._();

  /// 定时器集合
  static final Map<String, Timer?> _timers = {};

  /// 已调用集合
  static final Map<String, int?> _isCalled = {};

  /// 回调集合
  static final Map<String, VoidCallback?> _callbacks = {};

  /// 节流
  static void throttle(
    String tag,
    VoidCallback callback, {
    Duration wait = Duration.zero,
    bool immediately = true,
  }) {
    if (_timers[tag] != null) {
      return;
    }
    _callbacks[tag] = callback;
    if (wait == Duration.zero) {
      call(tag);
    } else {
      if (immediately && _isCalled[tag] == null) {
        _callOnce(tag);
      }
      _timers[tag] = Timer.periodic(wait, (timer) => call(tag));
    }
  }

  /// 调用
  static void call(String tag) {
    if (_callbacks[tag] == null || _isCalled[tag] != null) {
      cancel(tag);
      return;
    }
    _callbacks[tag]!();
    cancel(tag);
  }

  /// 仅调用一次
  static void _callOnce(String tag) {
    _callbacks[tag]!();
    _isCalled[tag] = 1;
  }

  /// 取消
  static void cancel(String tag) {
    _timers[tag]?.cancel();
    _timers.remove(tag);
    _callbacks.remove(tag);
    _isCalled[tag] = null;
  }
}
