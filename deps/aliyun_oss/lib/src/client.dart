import 'dart:async';

import 'package:aliyun_oss/src/method.dart';
import 'package:aliyun_oss/src/models/error.dart';
import 'package:aliyun_oss/src/models/request.dart';
import 'package:aliyun_oss/src/tools/log.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// 客户端类
class AliyunOssClient {
  /// 初始化参数
  static AliyunOssInitRequest? initRequest;

  /// 通道前缀
  static const _channelPrefix = 'aliyun_oss';

  /// 通道实例
  static const MethodChannel _channel =
      MethodChannel('$_channelPrefix/client', JSONMethodCodec());

  /// 单例
  static AliyunOssClient? _singleton;

  /// 初始化设置
  AliyunOssInitRequest? get initOptions => _initOptions;
  AliyunOssInitRequest? _initOptions;

  /// 是否已初始化
  bool get isInit => _isInit && initOptions != null && initOptions != null;
  bool _isInit = false;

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
    _initOptions = request;
    _isInit = true;
    return true;
  }

  /// 工具函数
  String getRemoteUrl(
    String bucketName,
    String objectKey,
  ) {
    assert(isInit);
    final _endpoint = initOptions!.endpoint;
    String _result = '';
    List<String> _endpointArr = [];
    if (_endpoint.startsWith('http://')) {
      _endpointArr = _endpoint.split('http://');
      _endpointArr.removeAt(0);
      _endpointArr.insert(0, '$bucketName.');
      _endpointArr.add('/$objectKey');
      _result = 'http://${_endpointArr.join().replaceAll('//', '/')}';
    } else if (_endpoint.startsWith('https://')) {
      _endpointArr = _endpoint.split('https://');
      _endpointArr.removeAt(0);
      _endpointArr.insert(0, '$bucketName.');
      _endpointArr.add('/$objectKey');
      _result = 'https://${_endpointArr.join().replaceAll('//', '/')}';
    } else {
      _endpointArr.insert(0, '$bucketName.');
      _endpointArr.add('/$objectKey');
      _result = 'https://${_endpointArr.join().replaceAll('//', '/')}';
    }
    return _result;
  }
}
