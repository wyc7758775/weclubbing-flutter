import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:aliyun_oos_pro/aliyun_controller.dart';
import 'package:flutter/services.dart';

class AliyunOosPro {
  static const MethodChannel _channel = const MethodChannel('aliyun_oos_pro');

  static const EventChannel _eventChannel =
      const EventChannel('aliyun_oos_pro_event');

  static Future<String?> get platformVersion async {
    final String? version = await _channel.invokeMethod('getPlatformVersion');
    return version;
  }

  /// 初始化
  static Future<void> init(
      {required String serviceUrl,
      required String endpoint,
      int? maxConcurrentRequestCount,
      int? timeoutIntervalForRequest,
      int? timeoutIntervalForResource}) async {
    final result = await _channel.invokeMethod("init", {
      "serviceUrl":
          serviceUrl, //"https://test.vicpalm.com/weclubbing/remote/oss/sts/url",
      "endpoint": endpoint, //"https://oss-cn-shenzhen.aliyuncs.com",
      "maxConcurrentRequestCount": maxConcurrentRequestCount ?? 5,
      "timeoutIntervalForRequest": timeoutIntervalForRequest ?? 30,
      "timeoutIntervalForResource": timeoutIntervalForResource ?? 24 * 60 * 60,
    });
    log(result.toString());
  }

  /// 普通上传
  static Future<void> uploadFile(
      {required String path,
      required fileName,
      required bucket,
      required bucketObject,
      required AliyunListener listener}) async {
    _eventChannel.receiveBroadcastStream({
      "action": "upload",
      "path": path,
      "bucketObject": "",
      "bucket": bucket,
      "fileName": fileName,
    }).listen((event) {
      Map<String, String> result = Map.from(event);
      if (result["type"] == "create") {
        String uploadId = result["uploadId"]!;
        listener.onCreate(uploadId);
        AliyunController().taskMap[uploadId] = listener;
      } else if (result["type"] == "success") {
        String url = result["url"]!;
        url = AliyunController().getRemoteUrl(bucket, url);
        listener.onSuccess(url);
      } else if (result["type"] == "error") {
        String error = result["error"]!;
        listener.onError(error);
      } else if (result["type"] == "progress") {
        String done = result["done"]!;
        String total = result["total"]!;
        listener.onProgress(double.parse(done), double.parse(total));
      }
    });
  }

  /// 分片上传
  static multipartUpload(
      {required String path,
      required fileName,
      required bucketObject,
      required bucket,
      required AliyunListener listener}) async {
    _eventChannel.receiveBroadcastStream({
      "action": "multipartUpload",
      "path": path,
      "bucketObject": "",
      "bucket": bucket,
      "fileName": fileName,
    }).listen((event) {
      Map<String, String> result = Map.from(event);
      if (result["type"] == "create") {
        String uploadId = result["uploadId"]!;
        listener.onCreate(uploadId);
        AliyunController().taskMap[uploadId] = listener;
      } else if (result["type"] == "success") {
        String url = result["url"]!;
        if(Platform.isIOS){
          url = AliyunController().getRemoteUrl(bucket, url);
        }
        listener.onSuccess(url);
      } else if (result["type"] == "error") {
        String error = result["error"]!;
        listener.onError(error);
      } else if (result["type"] == "progress") {
        String done = result["done"]!;
        String total = result["total"]!;
        listener.onProgress(double.parse(done), double.parse(total));
      }
    });
  }

  /// 下载
  static download({
    required String path,
    required String bucket,
    required String objectKey,
    required AliyunListener listener,
  }) async {
    _eventChannel.receiveBroadcastStream({
      "action": "download",
      "path": path,
      "bucket": bucket,
      "objectKey": objectKey,
    }).listen((event) {
      Map<String, String> result = Map.from(event);
      if (result["type"] == "create") {
        String uploadId = result["uploadId"]!;
        listener.onCreate(uploadId);
        AliyunController().taskMap[uploadId] = listener;
      } else if (result["type"] == "success") {
        String url = result["url"]!;
        listener.onSuccess(url);
      } else if (result["type"] == "error") {
        String error = result["error"]!;
        listener.onError(error);
      } else if (result["type"] == "progress") {
        String done = result["done"]!;
        String total = result["total"]!;
        listener.onProgress(double.parse(done), double.parse(total));
      }
    });
  }

  /// 取消任务
  static cancel({required String taskId}) async {
    final result = await _channel.invokeMethod("cancel", taskId);
    log(result.toString());
  }
}

class AliyunListener {
  Function(String taskId) onCreate;
  Function(String url) onSuccess;
  Function(String error) onError;
  Function(double done, double total) onProgress;

  AliyunListener(
      {required this.onCreate,
      required this.onSuccess,
      required this.onError,
      required this.onProgress});
}
