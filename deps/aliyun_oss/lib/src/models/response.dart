import 'package:aliyun_oss/src/tools/extension.dart';

///
class AliyunOssBaseResponse {
  ///
  const AliyunOssBaseResponse({
    required this.uploadId,
  });

  ///
  final String uploadId;

  ///
  factory AliyunOssBaseResponse.fromJson(Map<String, dynamic>? map) {
    if (map == null) return const AliyunOssBaseResponse(uploadId: '');
    return AliyunOssBaseResponse(
      uploadId: map.stringValue('uploadId') ?? '',
    );
  }

  ///
  Map<String, dynamic> toJson() => <String, dynamic>{'uploadId': uploadId};
}

///
class AliyunOssOnUploadingResponse extends AliyunOssBaseResponse {
  ///
  const AliyunOssOnUploadingResponse({
    required String uploadId,
    this.bytesSent = 0,
    this.totalByteSent = 0,
    this.totalBytesExpectedToSend = 0,
  }) : super(uploadId: uploadId);

  ///
  final int bytesSent;

  ///
  final int totalByteSent;

  ///
  final int totalBytesExpectedToSend;

  ///
  factory AliyunOssOnUploadingResponse.fromJson(Map<String, dynamic>? map) {
    if (map == null) return const AliyunOssOnUploadingResponse(uploadId: '');
    return AliyunOssOnUploadingResponse(
      uploadId: map.stringValue('uploadId') ?? '',
      bytesSent: map.intValue('bytesSent') ?? 0,
      totalByteSent: map.intValue('totalByteSent') ?? 0,
      totalBytesExpectedToSend: map.intValue('totalBytesExpectedToSend') ?? 0,
    );
  }

  ///
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['bytesSent'] = bytesSent;
    data['totalByteSent'] = totalByteSent;
    data['totalBytesExpectedToSend'] = totalBytesExpectedToSend;
    return data;
  }
}

///
class AliyunOssOnUploadedResponse extends AliyunOssBaseResponse {
  ///
  const AliyunOssOnUploadedResponse({
    required String uploadId,
    this.eTag,
    this.requestId,
    this.serverReturnJsonString,
  }) : super(uploadId: uploadId);

  ///
  final String? eTag;

  ///
  final String? requestId;

  ///
  final String? serverReturnJsonString;

  ///
  factory AliyunOssOnUploadedResponse.fromJson(Map<String, dynamic>? map) {
    if (map == null) return const AliyunOssOnUploadedResponse(uploadId: '');
    return AliyunOssOnUploadedResponse(
      uploadId: map.stringValue('uploadId') ?? '',
      eTag: map.stringValue('eTag'),
      requestId: map.stringValue('requestId'),
      serverReturnJsonString: map.stringValue('serverReturnJsonString'),
    );
  }

  ///
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['eTag'] = eTag;
    data['requestId'] = requestId;
    data['serverReturnJsonString'] = serverReturnJsonString;
    return data;
  }
}

///
class AliyunOssOnMultipartUploadingResponse
    extends AliyunOssOnUploadingResponse {
  ///
  const AliyunOssOnMultipartUploadingResponse({
    required String uploadId,
    int bytesSent = 0,
    int totalByteSent = 0,
    int totalBytesExpectedToSend = 0,
    this.partCount = 2,
    this.partNumber = 1,
  }) : super(
          uploadId: uploadId,
          bytesSent: bytesSent,
          totalByteSent: totalByteSent,
          totalBytesExpectedToSend: totalBytesExpectedToSend,
        );

  ///
  final int partCount;

  ///
  final int partNumber;

  ///
  factory AliyunOssOnMultipartUploadingResponse.fromJson(
      Map<String, dynamic>? map) {
    if (map == null) {
      return const AliyunOssOnMultipartUploadingResponse(uploadId: '');
    }
    return AliyunOssOnMultipartUploadingResponse(
      uploadId: map.stringValue('uploadId') ?? '',
      bytesSent: map.intValue('bytesSent') ?? 0,
      totalByteSent: map.intValue('totalByteSent') ?? 0,
      totalBytesExpectedToSend: map.intValue('totalBytesExpectedToSend') ?? 0,
      partCount: map.intValue('partCount') ?? 2,
      partNumber: map.intValue('partNumber') ?? 1,
    );
  }

  ///
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['bytesSent'] = bytesSent;
    data['totalByteSent'] = totalByteSent;
    data['totalBytesExpectedToSend'] = totalBytesExpectedToSend;
    data['partCount'] = partCount;
    data['partNumber'] = partNumber;
    return data;
  }
}

///
class AliyunOssOnMultipartUploadedResponse extends AliyunOssOnUploadedResponse {
  ///
  const AliyunOssOnMultipartUploadedResponse({
    required String uploadId,
    String? eTag,
    String? requestId,
    String? serverReturnJsonString,
    this.partCount = 2,
  }) : super(
          uploadId: uploadId,
          eTag: eTag,
          requestId: requestId,
          serverReturnJsonString: serverReturnJsonString,
        );

  ///
  final int partCount;

  ///
  factory AliyunOssOnMultipartUploadedResponse.fromJson(
      Map<String, dynamic>? map) {
    if (map == null) {
      return const AliyunOssOnMultipartUploadedResponse(uploadId: '');
    }
    return AliyunOssOnMultipartUploadedResponse(
      uploadId: map.stringValue('uploadId') ?? '',
      eTag: map.stringValue('eTag'),
      requestId: map.stringValue('requestId'),
      serverReturnJsonString: map.stringValue('serverReturnJsonString'),
      partCount: map.intValue('partCount') ?? 2,
    );
  }

  ///
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['eTag'] = eTag;
    data['requestId'] = requestId;
    data['serverReturnJsonString'] = serverReturnJsonString;
    data['partCount'] = partCount;
    return data;
  }
}
