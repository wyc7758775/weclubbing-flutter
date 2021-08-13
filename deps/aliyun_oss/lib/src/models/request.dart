import 'dart:convert';

import 'package:aliyun_oss/src/tools/log.dart';

///
class AliyunOssCallbackParam {
  ///
  const AliyunOssCallbackParam({
    required this.callbackUrl,
    this.callbackBody = '',
  });

  ///
  final String callbackUrl;

  ///
  final String callbackBody;

  ///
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

///
class AliyunOssBaseRequest {
  ///
  const AliyunOssBaseRequest({
    required this.uploadId,
  });

  ///
  final String uploadId;

  ///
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

///
class AliyunOssInitRequest {
  ///
  const AliyunOssInitRequest({
    required this.serverUrl,
    required this.endpoint,
    this.maxRetryCount = 3,
    this.timeoutIntervalForRequest = 30,
    this.timeoutIntervalForResource = 24 * 60 * 60,
  });

  ///
  final String serverUrl;

  ///
  final String endpoint;

  ///
  final int maxRetryCount;

  ///
  final int timeoutIntervalForRequest;

  ///
  final int timeoutIntervalForResource;

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() => <String, dynamic>{
        'serverUrl': serverUrl,
        'endpoint': endpoint,
        'maxRetryCount': maxRetryCount,
        'timeoutIntervalForRequest': timeoutIntervalForRequest,
        'timeoutIntervalForResource': timeoutIntervalForResource,
      };

  /// 打印
  void debugLog() => AliyunOssLog.v('AliyunOssInitRequest: ${toString()}');

  @override
  String toString() => toJson().toString();
}

///
class AliyunOssUploadRequest extends AliyunOssBaseRequest {
  ///
  const AliyunOssUploadRequest({
    required String uploadId,
    required this.bucketName,
    required this.objectKey,
    required this.filePath,
    this.waitUntilFinished = false,
    this.callbackParam,
    this.callbackVar = const <String, dynamic>{},
  }) : super(uploadId: uploadId);

  ///
  final String bucketName;

  ///
  final String objectKey;

  ///
  final String filePath;

  ///
  final bool waitUntilFinished;

  ///
  final AliyunOssCallbackParam? callbackParam;

  ///
  final Map<String, dynamic> callbackVar;

  ///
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

///
class AliyunOssInitMultipartUploadRequest {
  ///
  const AliyunOssInitMultipartUploadRequest({
    required this.bucketName,
    required this.objectKey,
  });

  ///
  final String bucketName;

  ///
  final String objectKey;

  ///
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

///
class AliyunOssMultipartUploadRequest extends AliyunOssBaseRequest {
  ///
  const AliyunOssMultipartUploadRequest({
    required String uploadId,
    required this.bucketName,
    required this.objectKey,
    required this.filePath,
    this.callbackParam,
    this.callbackVar = const <String, dynamic>{},
  }) : super(uploadId: uploadId);

  ///
  final String bucketName;

  ///
  final String objectKey;

  ///
  final String filePath;

  ///
  final AliyunOssCallbackParam? callbackParam;

  ///
  final Map<String, dynamic> callbackVar;

  ///
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['bucketName'] = bucketName;
    data['objectKey'] = objectKey;
    data['filePath'] = filePath;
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

///
class AliyunOssAbortMultipartUploadRequest extends AliyunOssBaseRequest {
  ///
  const AliyunOssAbortMultipartUploadRequest({
    required String uploadId,
    required this.bucketName,
    required this.objectKey,
  }) : super(uploadId: uploadId);

  ///
  final String bucketName;

  ///
  final String objectKey;

  ///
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

///
class AliyunOssListPartsRequest extends AliyunOssBaseRequest {
  ///
  const AliyunOssListPartsRequest({
    required String uploadId,
    required this.bucketName,
    required this.objectKey,
  }) : super(uploadId: uploadId);

  ///
  final String bucketName;

  ///
  final String objectKey;

  ///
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
