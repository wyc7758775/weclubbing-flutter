import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:aliyun_oss/src/tools/extension.dart';
import 'package:aliyun_oss/src/tools/log.dart';

/// 基础返回类
class AliyunOssBaseResponse {
  /// 构造
  const AliyunOssBaseResponse({
    required this.uploadId,
  });

  /// 上传id
  final String uploadId;

  /// 序列化
  factory AliyunOssBaseResponse.fromJson(Map<String, dynamic>? map) {
    if (map == null) return const AliyunOssBaseResponse(uploadId: '');
    return AliyunOssBaseResponse(
      uploadId: map.stringValue('uploadId') ?? '',
    );
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() => <String, dynamic>{'uploadId': uploadId};

  /// 打印
  void debugLog() => AliyunOssLog.v('AliyunOssBaseResponse: ${toString()}');

  @override
  String toString() => toJson().toString();
}

/// 上传中回调结果
class AliyunOssOnUploadingResponse extends AliyunOssBaseResponse {
  /// 构造
  const AliyunOssOnUploadingResponse({
    required String uploadId,
    this.totalByteSent = 0,
    this.totalBytesExpectedToSend = 0,
  }) : super(uploadId: uploadId);

  /// 已上传文件大小
  final int totalByteSent;

  /// 总上传文件大小
  final int totalBytesExpectedToSend;

  /// 序列化
  factory AliyunOssOnUploadingResponse.fromJson(Map<String, dynamic>? map) {
    if (map == null) return const AliyunOssOnUploadingResponse(uploadId: '');
    return AliyunOssOnUploadingResponse(
      uploadId: map.stringValue('uploadId') ?? '',
      totalByteSent: map.intValue('totalByteSent') ?? 0,
      totalBytesExpectedToSend: map.intValue('totalBytesExpectedToSend') ?? 0,
    );
  }

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['totalByteSent'] = totalByteSent;
    data['totalBytesExpectedToSend'] = totalBytesExpectedToSend;
    return data;
  }

  /// 打印
  @override
  void debugLog() =>
      AliyunOssLog.v('AliyunOssOnUploadingResponse: ${toString()}');

  @override
  String toString() => toJson().toString();
}

/// 上传结束回调结果
class AliyunOssOnUploadedResponse extends AliyunOssBaseResponse {
  /// 构造
  const AliyunOssOnUploadedResponse({
    required String uploadId,
    required this.bucketName,
    required this.objectKey,
    this.remoteUrl,
    this.eTag,
    this.requestId,
    this.serverReturnJsonString,
  }) : super(uploadId: uploadId);

  /// 仓库名称
  final String bucketName;

  /// 上传后的文件名称（及后缀）
  final String objectKey;

  /// 远端链接
  final String? remoteUrl;

  /// 可忽略
  final String? eTag;

  /// 可忽略
  final String? requestId;

  /// 若上传时设置了上传回调，可从此获取服务器返回结果(可忽略)
  final String? serverReturnJsonString;

  /// 序列化
  factory AliyunOssOnUploadedResponse.fromJson(Map<String, dynamic>? map) {
    if (map == null) {
      return const AliyunOssOnUploadedResponse(
          uploadId: '', bucketName: '', objectKey: '');
    }
    final _uploadId = map.stringValue('uploadId') ?? '';
    final _bucketName = map.stringValue('bucketName') ?? '';
    final _objectKey = map.stringValue('objectKey') ?? '';
    return AliyunOssOnUploadedResponse(
      uploadId: _uploadId,
      bucketName: _bucketName,
      objectKey: _objectKey,
      remoteUrl: AliyunOssClient().getRemoteUrl(_bucketName, _objectKey),
      eTag: map.stringValue('eTag'),
      requestId: map.stringValue('requestId'),
      serverReturnJsonString: map.stringValue('serverReturnJsonString'),
    );
  }

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['eTag'] = eTag;
    data['bucketName'] = bucketName;
    data['objectKey'] = objectKey;
    data['remoteUrl'] = remoteUrl;
    data['requestId'] = requestId;
    data['serverReturnJsonString'] = serverReturnJsonString;
    return data;
  }

  /// 打印
  @override
  void debugLog() =>
      AliyunOssLog.v('AliyunOssOnUploadedResponse: ${toString()}');

  @override
  String toString() => toJson().toString();
}

/// 分片上传中回调结果
class AliyunOssOnMultipartUploadingResponse
    extends AliyunOssOnUploadingResponse {
  /// 构造
  const AliyunOssOnMultipartUploadingResponse({
    required String uploadId,
    int totalByteSent = 0,
    int totalBytesExpectedToSend = 0,
    this.partCount = 2,
    this.partNumber = 1,
  }) : super(
          uploadId: uploadId,
          totalByteSent: totalByteSent,
          totalBytesExpectedToSend: totalBytesExpectedToSend,
        );

  /// 总分片数
  final int partCount;

  /// 第几个分片
  final int partNumber;

  /// 序列化
  factory AliyunOssOnMultipartUploadingResponse.fromJson(
      Map<String, dynamic>? map) {
    if (map == null) {
      return const AliyunOssOnMultipartUploadingResponse(uploadId: '');
    }
    return AliyunOssOnMultipartUploadingResponse(
      uploadId: map.stringValue('uploadId') ?? '',
      totalByteSent: map.intValue('totalByteSent') ?? 0,
      totalBytesExpectedToSend: map.intValue('totalBytesExpectedToSend') ?? 0,
      partCount: map.intValue('partCount') ?? 2,
      partNumber: map.intValue('partNumber') ?? 1,
    );
  }

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['totalByteSent'] = totalByteSent;
    data['totalBytesExpectedToSend'] = totalBytesExpectedToSend;
    data['partCount'] = partCount;
    data['partNumber'] = partNumber;
    return data;
  }

  /// 打印
  @override
  void debugLog() =>
      AliyunOssLog.v('AliyunOssOnMultipartUploadingResponse: ${toString()}');

  @override
  String toString() => toJson().toString();
}

/// 分片上传结束回调结果
class AliyunOssOnMultipartUploadedResponse extends AliyunOssOnUploadedResponse {
  /// 构造
  const AliyunOssOnMultipartUploadedResponse({
    required String uploadId,
    required String bucketName,
    required String objectKey,
    String? remoteUrl,
    String? eTag,
    String? requestId,
    String? serverReturnJsonString,
    this.partCount = 2,
  }) : super(
          uploadId: uploadId,
          bucketName: bucketName,
          objectKey: objectKey,
          remoteUrl: remoteUrl,
          eTag: eTag,
          requestId: requestId,
          serverReturnJsonString: serverReturnJsonString,
        );

  /// 总分片数
  final int partCount;

  /// 序列化
  factory AliyunOssOnMultipartUploadedResponse.fromJson(
      Map<String, dynamic>? map) {
    if (map == null) {
      return const AliyunOssOnMultipartUploadedResponse(
          uploadId: '', bucketName: '', objectKey: '');
    }
    final _uploadId = map.stringValue('uploadId') ?? '';
    final _bucketName = map.stringValue('bucketName') ?? '';
    final _objectKey = map.stringValue('objectKey') ?? '';
    return AliyunOssOnMultipartUploadedResponse(
      uploadId: _uploadId,
      bucketName: _bucketName,
      objectKey: _objectKey,
      remoteUrl: AliyunOssClient().getRemoteUrl(_bucketName, _objectKey),
      eTag: map.stringValue('eTag'),
      requestId: map.stringValue('requestId'),
      serverReturnJsonString: map.stringValue('serverReturnJsonString'),
      partCount: map.intValue('partCount') ?? 2,
    );
  }

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['eTag'] = eTag;
    data['requestId'] = requestId;
    data['serverReturnJsonString'] = serverReturnJsonString;
    data['partCount'] = partCount;
    return data;
  }

  /// 打印
  @override
  void debugLog() =>
      AliyunOssLog.v('AliyunOssOnMultipartUploadedResponse: ${toString()}');

  @override
  String toString() => toJson().toString();
}
