part of '../weclubbing_helper.dart';

/// 扩展数字
extension NumExtension on num {
  double min(num a) {
    return math.min(a.toDouble(), this.toDouble());
  }

  double max(num a) {
    return math.max(a.toDouble(), this.toDouble());
  }
}
