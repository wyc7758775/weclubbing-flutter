// ignore_for_file: avoid_classes_with_only_static_members
// ignore_for_file: non_constant_identifier_names

import 'package:flutter/foundation.dart';

/// 打印类
class AliyunPushLog {
  /// 标签
  static String TAG = 'AliyunPush';

  /// 打印
  static void e(Object object, {String? tag}) {
    _printLog(tag, ' | E | ', object);
  }

  /// 打印
  static void v(Object object, {String? tag}) {
    _printLog(tag, ' | V | ', object);
  }

  /// 打印
  static void _printLog(String? tag, String stag, Object object) {
    final sb = StringBuffer();
    sb.write(tag == null || tag.isEmpty ? TAG : tag);
    sb.write(stag);
    sb.write(object);
    debugPrint(sb.toString());
  }
}
