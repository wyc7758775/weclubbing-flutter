import 'dart:convert';

import 'package:aliyun_oss/src/tools/log.dart';

/// 回调参数类
class AliyunOssCallbackParam {
  /// 构造
  const AliyunOssCallbackParam({
    required this.callbackUrl,
    this.callbackBody = '',
  });

  /// 回调地址
  final String callbackUrl;

  /// 回调参数
  final String callbackBody;

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'callbackUrl': callbackUrl,
      'callbackBody': callbackBody,
    };
  }

  /// 打印
  void debugLog() => AliyunOssLog.v('AliyunOssCallbackParam: ${toString()}');

  @override
  String toString() => toJson().toString();
}

/// 基础请求类
class AliyunOssBaseRequest {
  /// 构造
  const AliyunOssBaseRequest({
    required this.uploadId,
  });

  /// 上传id
  final String uploadId;

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'uploadId': uploadId,
    };
  }

  /// 打印
  void debugLog() => AliyunOssLog.v('AliyunOssBaseRequest: ${toString()}');

  @override
  String toString() => toJson().toString();
}

/// 初始化参数
class AliyunOssInitRequest {
  /// 构造
  const AliyunOssInitRequest({
    required this.serverUrl,
    required this.endpoint,
    this.bucketName,
    this.maxRetryCount = 3,
    this.maxConcurrentRequestCount = 5,
    this.timeoutIntervalForRequest = 30,
    this.timeoutIntervalForResource = 24 * 60 * 60,
  });

  /// 服务器地址
  final String serverUrl;

  /// 上传地址
  final String endpoint;

  /// 仓库名称
  final String? bucketName;

  /// 最大重试次数
  final int maxRetryCount;

  /// 最大并发数量
  final int maxConcurrentRequestCount;

  /// 网络请求的超时时间
  final int timeoutIntervalForRequest;

  /// 允许资源传输的最长时间
  final int timeoutIntervalForResource;

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() => <String, dynamic>{
        'serverUrl': serverUrl,
        'endpoint': endpoint,
        'bucketName': bucketName,
        'maxRetryCount': maxRetryCount,
        'maxConcurrentRequestCount': maxConcurrentRequestCount,
        'timeoutIntervalForRequest': timeoutIntervalForRequest,
        'timeoutIntervalForResource': timeoutIntervalForResource,
      };

  /// 打印
  void debugLog() => AliyunOssLog.v('AliyunOssInitRequest: ${toString()}');

  @override
  String toString() => toJson().toString();
}

/// 上传参数
class AliyunOssUploadRequest extends AliyunOssBaseRequest {
  /// 构造
  const AliyunOssUploadRequest({
    required String uploadId,
    required this.bucketName,
    required this.objectKey,
    required this.filePath,
    this.waitUntilFinished = false,
    this.callbackParam,
    this.callbackVar = const <String, dynamic>{},
  }) : super(uploadId: uploadId);

  /// 仓库名称
  final String bucketName;

  /// 上传后的文件路径，目录+文件名称（及后缀）
  final String objectKey;

  /// 文件路径
  final String filePath;

  /// 是否阻塞直到上传完成
  final bool waitUntilFinished;

  /// 回调设置
  final AliyunOssCallbackParam? callbackParam;

  /// 回调参数
  final Map<String, dynamic> callbackVar;

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['bucketName'] = bucketName;
    data['objectKey'] = objectKey;
    data['filePath'] = filePath;
    data['waitUntilFinished'] = waitUntilFinished;
    data['callbackParam'] =
        jsonEncode(callbackParam?.toJson() ?? const <String, dynamic>{});
    data['callbackVar'] = jsonEncode(callbackVar);
    return data;
  }

  /// 打印
  @override
  void debugLog() => AliyunOssLog.v('AliyunOssUploadRequest: ${toString()}');

  @override
  String toString() => toJson().toString();
}

/// 初始化分片上传参数
class AliyunOssInitMultipartUploadRequest {
  /// 构造
  const AliyunOssInitMultipartUploadRequest({
    required this.bucketName,
    required this.objectKey,
  });

  /// 仓库名称
  final String bucketName;

  /// 上传后的文件路径，目录+文件名称（及后缀）
  final String objectKey;

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'objectKey': objectKey,
    };
  }

  /// 打印
  void debugLog() =>
      AliyunOssLog.v('AliyunOssInitMultipartUploadRequest: ${toString()}');

  @override
  String toString() => toJson().toString();
}

/// 分片上传参数
class AliyunOssMultipartUploadRequest extends AliyunOssBaseRequest {
  /// 构造
  const AliyunOssMultipartUploadRequest({
    required String uploadId,
    required this.bucketName,
    required this.objectKey,
    required this.filePath,
    this.partCount = 2,
    this.callbackParam,
    this.callbackVar = const <String, dynamic>{},
  }) : super(uploadId: uploadId);

  /// 仓库名称
  final String bucketName;

  /// 上传后的文件路径，目录+文件名称（及后缀）
  final String objectKey;

  /// 文件路径
  final String filePath;

  /// 总分片数
  final int partCount;

  /// 回调设置
  final AliyunOssCallbackParam? callbackParam;

  /// 回调参数
  final Map<String, dynamic> callbackVar;

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['bucketName'] = bucketName;
    data['objectKey'] = objectKey;
    data['filePath'] = filePath;
    data['partCount'] = partCount;
    data['callbackParam'] =
        jsonEncode(callbackParam?.toJson() ?? const <String, dynamic>{});
    data['callbackVar'] = jsonEncode(callbackVar);
    return data;
  }

  /// 打印
  @override
  void debugLog() =>
      AliyunOssLog.v('AliyunOssMultipartUploadRequest: ${toString()}');

  @override
  String toString() => toJson().toString();
}

/// 暂停分片上传参数
class AliyunOssAbortMultipartUploadRequest extends AliyunOssBaseRequest {
  /// 构造
  const AliyunOssAbortMultipartUploadRequest({
    required String uploadId,
    required this.bucketName,
    required this.objectKey,
  }) : super(uploadId: uploadId);

  /// 仓库名称
  final String bucketName;

  /// 上传后的文件路径，目录+文件名称（及后缀）
  final String objectKey;

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['bucketName'] = bucketName;
    data['objectKey'] = objectKey;
    return data;
  }

  /// 打印
  @override
  void debugLog() =>
      AliyunOssLog.v('AliyunOssAbortMultipartUploadRequest: ${toString()}');

  @override
  String toString() => toJson().toString();
}

/// 分片列表参数
class AliyunOssListPartsRequest extends AliyunOssBaseRequest {
  /// 构造
  const AliyunOssListPartsRequest({
    required String uploadId,
    required this.bucketName,
    required this.objectKey,
  }) : super(uploadId: uploadId);

  /// 仓库名称
  final String bucketName;

  /// 上传后的文件路径，目录+文件名称（及后缀）
  final String objectKey;

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['bucketName'] = bucketName;
    data['objectKey'] = objectKey;
    return data;
  }

  /// 打印
  @override
  void debugLog() => AliyunOssLog.v('AliyunOssListPartsRequest: ${toString()}');

  @override
  String toString() => toJson().toString();
}
