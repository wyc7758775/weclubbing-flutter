part of '../weclubbing_helper.dart';

/// 防抖
/// 在一段时间内连续触发事件只执行一次
/// 连续触发事件会重新计算函数执行时间
class DebounceHelper {
  /// 单例
  static DebounceHelper? _instance;

  /// 单例
  factory DebounceHelper() {
    _instance ??= DebounceHelper._();
    return _instance!;
  }

  /// 构造
  DebounceHelper._();

  /// 构造
  // factory DebounceHelper();

  /// 定时器集合
  static final Map<String, Timer?> _timers = {};

  /// 定时器集合
  static final Map<String, Timer?> _maxDurationTimers = {};

  /// 已调用集合
  static final Map<String, int?> _isCalled = {};

  /// 防抖
  ///
  /// 参数：
  ///
  /// tag String 标签
  /// callback 回调
  /// duration 等待时间
  /// maxDuration 最大等待时间
  /// immediately 立即允许
  static void debounce(
    String tag,
    VoidCallback callback, {
    Duration wait = Duration.zero,
    Duration maxWait = Duration.zero,
    bool immediately = true,
  }) {
    assert(maxWait == Duration.zero || maxWait >= wait);
    _timers[tag]?.cancel();
    if (wait == Duration.zero) {
      _call(tag, callback);
    } else {
      if (immediately && _isCalled[tag] == null) {
        _callOnce(tag, callback);
      }
      if (!immediately &&
          _isCalled[tag] == null &&
          maxWait != Duration.zero &&
          _maxDurationTimers[tag] == null) {
        _maxDurationTimers[tag] =
            Timer(maxWait, () => _callOnce(tag, callback));
      }
      _timers[tag] = Timer(wait, () => _call(tag, callback));
    }
  }

  /// 调用
  static void _call(String tag, VoidCallback callback) {
    if (_isCalled[tag] == null) {
      callback();
    }
    cancel(tag);
  }

  /// 仅调用一次
  static void _callOnce(String tag, VoidCallback callback) {
    callback();
    _isCalled[tag] = 1;
  }

  /// 取消
  static void cancel(String tag) {
    _timers[tag]?.cancel();
    _timers.remove(tag);
    _maxDurationTimers[tag]?.cancel();
    _maxDurationTimers.remove(tag);
    _isCalled[tag] = null;
  }
}
