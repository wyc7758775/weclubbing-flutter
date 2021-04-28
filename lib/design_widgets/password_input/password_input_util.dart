import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/foundation.dart';

/// 获取圆角
Radius getInnerRadius(Radius outerRadius, double strokeWidth) {
  final x = math.max(outerRadius.x - strokeWidth / 2, 0.0);
  final y = math.max(outerRadius.y - strokeWidth / 2, 0.0);
  return Radius.elliptical(x, y);
}

/// 字符扩展
extension DSPasswordInputStringExt on String? {
  /// 若 null 则空字符
  String orEmpty() => this ?? '';
}

///
extension DSPasswordInputNumListExtension<T extends num> on Iterable<T> {
  /// 返回列表的总和，即使列表为空
  T sumList() {
    if (T == int) {
      var sum = 0;
      forEach((n) => sum += n as int);
      return sum as T;
    } else if (T == double) {
      var sum = 0.0;
      forEach((n) => sum += n);
      return sum as T;
    }
    throw AssertionError("not support type:${T.runtimeType}");
  }
}

/// web 相关
bool overrideDebugWebValue = false;

/// 是否 web
bool isWeb() => overrideDebugWebValue || kIsWeb;

/// 返回设备最小字体大小
double platformMiniFontSize() {
  try {
    if (isWeb()) {
      // 网页字体大小不得小于1
      return 1;
    }
    return double.minPositive;
  } catch (_) {
    return 1;
  }
}
