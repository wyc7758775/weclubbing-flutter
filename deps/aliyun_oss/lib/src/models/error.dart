import 'package:aliyun_oss/src/tools/log.dart';
import 'package:flutter/material.dart';

/// 错误类
@immutable
class AliyunOssError {
  /// 构造
  const AliyunOssError({
    this.uploadId,
    this.code = -1,
    this.description = 'UNKNOW',
  });

  /// 上传id
  final String? uploadId;

  /// 错误代码
  final int code;

  /// 错误描述
  final String description;

  /// 序列化为 [AliyunOssError]
  factory AliyunOssError.fromJson(Map<String, dynamic>? map) {
    if (map == null) {
      return const AliyunOssError();
    }
    return AliyunOssError(
      uploadId: map['uploadId'] as String?,
      code: (map['code'] ?? -1) as int,
      description: (map['description'] ?? 'UNKNOW') as String,
    );
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['uploadId'] = uploadId;
    data['code'] = code;
    data['description'] = description;
    return data;
  }

  /// 异常上报
  static void hasErrorFromResult(Map<String, dynamic>? map,
      {bool checkNull = true}) {
    final isNull = map == null;
    if (checkNull && isNull) {
      throw const AliyunOssError();
    }
    if (isNull) {
      return;
    }
    if (map['error'] != null) {
      final _error =
          AliyunOssError.fromJson(map['error'] as Map<String, dynamic>);
      AliyunOssLog.v(_error.toString());
      throw _error;
    }
  }

  /// 打印
  void debugLog() => debugPrint('aliyun oss error: ${toString()}');

  @override
  String toString() => toJson().toString();
}
