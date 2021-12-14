import 'package:aliyun_push/src/tools/log.dart';
import 'package:flutter/material.dart';

import '../tools/extension.dart';

/// 结果
@immutable
class AliyunPushResponse<T> {
  /// 构造
  const AliyunPushResponse({
    this.success = false,
    this.response,
    this.errorCode,
    this.errorMessage,
  });

  /// 是否成功
  final bool success;

  /// 结果
  final T? response;

  /// 错误代码
  final String? errorCode;

  /// 错误消息
  final String? errorMessage;

  /// 序列化为 [AliyunPushResponse]
  factory AliyunPushResponse.fromJson(Map<String, dynamic>? map) {
    if (map == null) {
      return const AliyunPushResponse();
    }
    return AliyunPushResponse<T>(
      success: map.boolValue('success'),
      response: map['response'] as T?,
      errorCode: map.stringValue('errorCode'),
      errorMessage: map.stringValue('errorMessage'),
    );
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['success'] = success;
    data['response'] = response;
    data['errorCode'] = errorCode;
    data['errorMessage'] = errorMessage;
    return data;
  }

  /// 异常上报
  static void hasErrorFromResult(Map<String, dynamic>? map,
      {bool checkNull = true}) {
    final isNull = map == null;
    if (checkNull && isNull) {
      throw const AliyunPushResponse<dynamic>();
    }
    if (isNull) {
      return;
    }
    if (map['errorCode'] != null) {
      final _error = AliyunPushResponse<dynamic>.fromJson(
          map['errorCode'] as Map<String, dynamic>);
      AliyunPushLog.v(_error.toString());
      throw _error;
    }
  }

  /// 打印
  void debugLog() => debugPrint('aliyun push error: ${toString()}');

  @override
  String toString() => toJson().toString();
}
