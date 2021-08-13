import 'dart:async';

import 'package:aliyun_oss/src/listeners.dart';
import 'package:aliyun_oss/src/method.dart';
import 'package:aliyun_oss/src/models/error.dart';
import 'package:aliyun_oss/src/models/request.dart';
import 'package:aliyun_oss/src/models/response.dart';
import 'package:aliyun_oss/src/tools/log.dart';
import 'package:flutter/services.dart';

/// 客户端类
class AliyunOssUpload {
  /// 通道前缀
  static const _channelPrefix = 'aliyun_oss';

  /// 通道实例
  static const MethodChannel _channel =
      MethodChannel('$_channelPrefix/upload', JSONMethodCodec());

  /// 单例
  static AliyunOssUpload? _singleton;

  /// 单例
  factory AliyunOssUpload() {
    _singleton ??= AliyunOssUpload._();
    return _singleton!;
  }

  /// 连接监听集合
  final _uploadListeners = <AliyunOssUploadListener>[];

  /// 多设备监听集合
  final _multipartUploadListeners = <AliyunOssMultipartUploadListener>[];

  /// 构造
  AliyunOssUpload._() {
    Future<void> _aliyunOssUploadCall(MethodCall call) async {
      AliyunOssLog.v('AliyunOssUpload: ${call.toString()}');
      final argMap =
          (call.arguments ?? <String, dynamic>{}) as Map<String, dynamic>;
      if (call.method == AliyunOssMethod.onUploading) {
        return _onUploading(argMap);
      } else if (call.method == AliyunOssMethod.onUploadSuccess) {
        return _onUploadSuccess(argMap);
      } else if (call.method == AliyunOssMethod.onUploadError) {
        return _onUploadError(argMap);
      } else if (call.method == AliyunOssMethod.onMultipartUploading) {
        return _onMultipartUploading(argMap);
      } else if (call.method == AliyunOssMethod.onMultipartUploadSuccess) {
        return _onMultipartUploadSuccess(argMap);
      } else if (call.method == AliyunOssMethod.onMultipartUploadError) {
        return _onMultipartUploadError(argMap);
      }
    }

    _channel.setMethodCallHandler(_aliyunOssUploadCall);
  }

  ///
  Future<String> upload(AliyunOssUploadRequest request) async {
    request.debugLog();
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunOssMethod.upload, request.toJson());
    AliyunOssLog.v('upload result: $_result');
    AliyunOssError.hasErrorFromResult(_result);
    final _data = AliyunOssBaseResponse.fromJson(
        _result?[AliyunOssMethod.upload] as Map<String, dynamic>?);
    return _data.uploadId;
  }

  ///
  Future<String> cancelUpload(AliyunOssBaseRequest request) async {
    request.debugLog();
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunOssMethod.cancelUpload, request.toJson());
    AliyunOssLog.v('cancelUpload result: $_result');
    AliyunOssError.hasErrorFromResult(_result);
    final _data = AliyunOssBaseResponse.fromJson(
        _result?[AliyunOssMethod.cancelUpload] as Map<String, dynamic>?);
    return _data.uploadId;
  }

  ///
  Future<String> initMultipartUpload(
      AliyunOssInitMultipartUploadRequest request) async {
    request.debugLog();
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunOssMethod.initMultipartUpload, request.toJson());
    AliyunOssLog.v('initMultipartUpload result: $_result');
    AliyunOssError.hasErrorFromResult(_result);
    final _data = AliyunOssBaseResponse.fromJson(
        _result?[AliyunOssMethod.initMultipartUpload] as Map<String, dynamic>?);
    return _data.uploadId;
  }

  ///
  Future<String> multipartUpload(
      AliyunOssMultipartUploadRequest request) async {
    request.debugLog();
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunOssMethod.multipartUpload, request.toJson());
    AliyunOssLog.v('multipartUpload result: $_result');
    AliyunOssError.hasErrorFromResult(_result);
    final _data = AliyunOssBaseResponse.fromJson(
        _result?[AliyunOssMethod.multipartUpload] as Map<String, dynamic>?);
    return _data.uploadId;
  }

  ///
  Future<String> abortMultipartUpload(
      AliyunOssAbortMultipartUploadRequest request) async {
    request.debugLog();
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunOssMethod.abortMultipartUpload, request.toJson());
    AliyunOssLog.v('abortMultipartUpload result: $_result');
    AliyunOssError.hasErrorFromResult(_result);
    final _data = AliyunOssBaseResponse.fromJson(
        _result?[AliyunOssMethod.abortMultipartUpload]
            as Map<String, dynamic>?);
    return _data.uploadId;
  }

  ///
  Future<String> listParts(AliyunOssListPartsRequest request) async {
    request.debugLog();
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunOssMethod.listParts, request.toJson());
    AliyunOssLog.v('listParts result: $_result');
    AliyunOssError.hasErrorFromResult(_result);
    final _data = AliyunOssBaseResponse.fromJson(
        _result?[AliyunOssMethod.listParts] as Map<String, dynamic>?);
    return _data.uploadId;
  }

  ///
  void addUploadListener(AliyunOssUploadListener listener) {
    _uploadListeners.add(listener);
  }

  ///
  void removeUploadListener(AliyunOssUploadListener listener) {
    _uploadListeners.remove(listener);
  }

  ///
  void addMultipartUploadListener(AliyunOssMultipartUploadListener listener) {
    _multipartUploadListeners.add(listener);
  }

  ///
  void removeMultipartUploadListener(
      AliyunOssMultipartUploadListener listener) {
    _multipartUploadListeners.remove(listener);
  }

  ///
  void _onUploading(Map<String, dynamic>? map) {
    final _result = map?[AliyunOssMethod.onUploading] as Map<String, dynamic>?;
    if (_result != null) {
      final _data = AliyunOssOnUploadingResponse.fromJson(_result);
      for (final listener in _uploadListeners) {
        listener.onUploading(_data);
      }
    }
  }

  ///
  void _onUploadSuccess(Map<String, dynamic>? map) {
    final _result =
        map?[AliyunOssMethod.onUploadSuccess] as Map<String, dynamic>?;
    if (_result != null) {
      final _data = AliyunOssOnUploadedResponse.fromJson(_result);
      for (final listener in _uploadListeners) {
        listener.onUploadSuccess(_data);
      }
    }
  }

  ///
  void _onUploadError(Map<String, dynamic>? map) {
    final _result =
        map?[AliyunOssMethod.onUploadError] as Map<String, dynamic>?;
    if (_result != null) {
      final _data = AliyunOssError.fromJson(_result);
      for (final listener in _uploadListeners) {
        listener.onUploadError(_data);
      }
    }
  }

  ///
  void _onMultipartUploading(Map<String, dynamic>? map) {
    final _result =
        map?[AliyunOssMethod.onMultipartUploading] as Map<String, dynamic>?;
    if (_result != null) {
      final _data = AliyunOssOnMultipartUploadingResponse.fromJson(_result);
      for (final listener in _multipartUploadListeners) {
        listener.onMultipartUploading(_data);
      }
    }
  }

  ///
  void _onMultipartUploadSuccess(Map<String, dynamic>? map) {
    final _result =
        map?[AliyunOssMethod.onUploadSuccess] as Map<String, dynamic>?;
    if (_result != null) {
      final _data = AliyunOssOnMultipartUploadedResponse.fromJson(_result);
      for (final listener in _multipartUploadListeners) {
        listener.onMultipartUploadSuccess(_data);
      }
    }
  }

  ///
  void _onMultipartUploadError(Map<String, dynamic>? map) {
    final _result =
        map?[AliyunOssMethod.onMultipartUploadError] as Map<String, dynamic>?;
    if (_result != null) {
      final _data = AliyunOssError.fromJson(_result);
      for (final listener in _multipartUploadListeners) {
        listener.onMultipartUploadError(_data);
      }
    }
  }
}
