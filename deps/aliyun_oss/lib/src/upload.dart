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

  /// 任务栈
  Map<String, AliyunListener> taskMap = <String, AliyunListener>{};

  /// 连接监听集合
  final _uploadListeners = <AliyunOssUploadListener>[];

  /// 多设备监听集合
  final _multipartUploadListeners = <AliyunOssMultipartUploadListener>[];

  /// 构造
  AliyunOssUpload._() {
    Future<void> _aliyunOssUploadCall(MethodCall call) async {
      final argMap =
          (call.arguments ?? <String, dynamic>{}) as Map<String, dynamic>;

      try {
        analysisResult(
          call: call,
          result: argMap,
        );
      } catch (_) {}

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

  /// 上传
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

  /// 取消上传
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

  /// 初始化分片上传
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

  /// 分片上传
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

  /// 暂停分片上传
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

  /// 分片列表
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

  /// 添加上传监听
  void addUploadListener(AliyunOssUploadListener listener) {
    _uploadListeners.add(listener);
  }

  /// 移除上传监听
  void removeUploadListener(AliyunOssUploadListener listener) {
    _uploadListeners.removeWhere((e) => e == listener);
  }

  /// 添加分片上传监听
  void addMultipartUploadListener(AliyunOssMultipartUploadListener listener) {
    _multipartUploadListeners.add(listener);
  }

  /// 移除分片上传监听
  void removeMultipartUploadListener(
      AliyunOssMultipartUploadListener listener) {
    _multipartUploadListeners.removeWhere((e) => e == listener);
  }

  /// 上传中回调
  void _onUploading(Map<String, dynamic>? map) {
    final _result = map?[AliyunOssMethod.onUploading] as Map<String, dynamic>?;
    if (_result != null) {
      final _data = AliyunOssOnUploadingResponse.fromJson(_result);
      // AliyunOssLog.v('AliyunOssUpload onUploading: ${_data.toString()}');
      for (final listener in _uploadListeners) {
        listener.onUploading(_data);
      }
    }
  }

  /// 上传成功回调
  void _onUploadSuccess(Map<String, dynamic>? map) {
    final _result =
        map?[AliyunOssMethod.onUploadSuccess] as Map<String, dynamic>?;
    if (_result != null) {
      final _data = AliyunOssOnUploadedResponse.fromJson(_result);
      AliyunOssLog.v('AliyunOssUpload onUploadSuccess: ${_data.toString()}');
      for (final listener in _uploadListeners) {
        listener.onUploadSuccess(_data);
      }
    }
  }

  /// 上传失败回调
  void _onUploadError(Map<String, dynamic>? map) {
    final _result =
        map?[AliyunOssMethod.onUploadError] as Map<String, dynamic>?;
    if (_result != null) {
      final _data = AliyunOssError.fromJson(_result);
      AliyunOssLog.v('AliyunOssUpload onUploadError: ${_data.toString()}');
      for (final listener in _uploadListeners) {
        listener.onUploadError(_data);
      }
    }
  }

  /// 分片上传中回调
  void _onMultipartUploading(Map<String, dynamic>? map) {
    final _result =
        map?[AliyunOssMethod.onMultipartUploading] as Map<String, dynamic>?;
    if (_result != null) {
      final _data = AliyunOssOnMultipartUploadingResponse.fromJson(_result);
      // AliyunOssLog.v(
      //     'AliyunOssUpload onMultipartUploading: ${_data.toString()}');
      for (final listener in _multipartUploadListeners) {
        listener.onMultipartUploading(_data);
      }
    }
  }

  /// 分片上传成功回调
  void _onMultipartUploadSuccess(Map<String, dynamic>? map) {
    final _result =
        map?[AliyunOssMethod.onUploadSuccess] as Map<String, dynamic>?;
    if (_result != null) {
      final _data = AliyunOssOnMultipartUploadedResponse.fromJson(_result);
      AliyunOssLog.v(
          'AliyunOssUpload onMultipartUploadSuccess: ${_data.toString()}');
      for (final listener in _multipartUploadListeners) {
        listener.onMultipartUploadSuccess(_data);
      }
    }
  }

  /// 分片上传失败回调
  void _onMultipartUploadError(Map<String, dynamic>? map) {
    final _result =
        map?[AliyunOssMethod.onMultipartUploadError] as Map<String, dynamic>?;
    if (_result != null) {
      final _data = AliyunOssError.fromJson(_result);
      AliyunOssLog.v(
          'AliyunOssUpload onMultipartUploadError: ${_data.toString()}');
      for (final listener in _multipartUploadListeners) {
        listener.onMultipartUploadError(_data);
      }
    }
  }

  /// 解析数据返回
  void analysisResult(
      {required MethodCall call, required Map<String, dynamic> result}) {
    final temp = result[call.method] as Map<String, dynamic>?;

    final uploadId = temp?["uploadId"].toString();

    if (uploadId == null || uploadId.isEmpty) {
      return;
    }

    if (call.method == AliyunOssMethod.onUploading) {
      final _data = AliyunOssOnUploadingResponse.fromJson(temp);
      taskMap[uploadId]!.onProgress(
          _data.uploadId, _data.totalByteSent, _data.totalBytesExpectedToSend);
    } else if (call.method == AliyunOssMethod.onUploadSuccess) {
      final _data = AliyunOssOnUploadedResponse.fromJson(temp);
      taskMap[uploadId]!
          .onSuccess(_data.uploadId, _data.remoteUrl ?? "", _data.objectKey);
    } else if (call.method == AliyunOssMethod.onUploadError) {
      final _data = AliyunOssError.fromJson(temp);
      taskMap[uploadId]!.onError(_data.uploadId ?? "", _data.toString());
    } else if (call.method == AliyunOssMethod.onMultipartUploading) {
      final _data = AliyunOssOnMultipartUploadingResponse.fromJson(temp);
      taskMap[uploadId]!.onProgress(
          _data.uploadId, _data.totalByteSent, _data.totalBytesExpectedToSend);
    } else if (call.method == AliyunOssMethod.onMultipartUploadSuccess) {
      final _data = AliyunOssOnMultipartUploadedResponse.fromJson(temp);
      taskMap[uploadId]!
          .onSuccess(_data.uploadId, _data.remoteUrl ?? "", _data.objectKey);
    } else if (call.method == AliyunOssMethod.onMultipartUploadError) {
      final _data = AliyunOssError.fromJson(temp);
      taskMap[uploadId]!.onError(_data.uploadId ?? "", _data.toString());
    }
  }
}

/// 上传回调
class AliyunListener {
  /// 创建
  Function(String uploadId) onCreate;

  /// 成功
  Function(String uploadId, String url, String objectKey) onSuccess;

  /// 失败
  Function(String uploadId, String error) onError;

  /// 进度
  Function(String uploadId, int done, int total) onProgress;

  ///
  AliyunListener(
      {required this.onCreate,
      required this.onSuccess,
      required this.onError,
      required this.onProgress});
}
