import 'dart:async';

import 'package:aliyun_oss/src/method.dart';
import 'package:aliyun_oss/src/models/error.dart';
import 'package:aliyun_oss/src/models/request.dart';
import 'package:aliyun_oss/src/tools/log.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// 客户端类
class AliyunOssClient {
  /// 通道前缀
  static const _channelPrefix = 'aliyun_oss';

  /// 通道实例
  static const MethodChannel _channel =
      MethodChannel('$_channelPrefix/client', JSONMethodCodec());

  /// 单例
  static AliyunOssClient? _singleton;

  /// 单例
  factory AliyunOssClient() {
    _singleton ??= AliyunOssClient._();
    return _singleton!;
  }

  /// 构造
  AliyunOssClient._() {
    Future<void> _aliyunOssClientCall(MethodCall call) async {
      AliyunOssLog.v('AliyunOssClient: ${call.toString()}');
    }

    _channel.setMethodCallHandler(_aliyunOssClientCall);
  }

  /// 允许打印日志
  Future<bool> enableLog({bool enable = !kReleaseMode}) async {
    AliyunOssLog.v('enableLog: enable($enable)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunOssMethod.enableLog, <String, dynamic>{'enable': enable});
    AliyunOssLog.v('enableLog result: $_result');
    AliyunOssError.hasErrorFromResult(_result);
    return true;
  }

  /// 初始化
  Future<bool> init(AliyunOssInitRequest request) async {
    request.debugLog();
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunOssMethod.init, request.toJson());
    AliyunOssLog.v('init result: $_result');
    AliyunOssError.hasErrorFromResult(_result);
    return true;
  }
}
