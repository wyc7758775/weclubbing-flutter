import 'package:flutter/cupertino.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';

/// 错误类
@immutable
class EMError {
  /// 构造
  const EMError({
    this.code = -1,
    this.description = 'UNKNOW',
  });

  /// 错误代码
  final int code;

  /// 错误描述
  final String description;

  /// 序列化为 [EMError]
  factory EMError.fromJson(Map<String, dynamic>? map) {
    if (map == null) {
      return const EMError();
    }
    return EMError(
      code: (map['code'] ?? -1) as int,
      description: (map['description'] ?? 'UNKNOW') as String,
    );
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['code'] = code;
    data['description'] = description;
    return data;
  }

  /// 异常上报
  static void hasErrorFromResult(Map<String, dynamic>? map,
      {bool checkNull = true}) {
    final isNull = map == null;
    if (checkNull && isNull) {
      throw const EMError();
    }
    if (isNull) {
      return;
    }
    if (map!['error'] != null) {
      final _error = EMError.fromJson(map['error'] as Map<String, dynamic>);
      EMLog.v('error: ${_error.toString()}');
      throw _error;
    }
  }

  /// 打印
  void debugLog() => debugPrint('EMError: ${toString()}');

  @override
  String toString() => toJson().toString();
}
