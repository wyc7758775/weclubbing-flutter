// ignore_for_file: constant_identifier_names

import 'package:aliyun_oss/src/models/error.dart';
import 'package:aliyun_oss/src/models/response.dart';

/// 上传监听接口
abstract class AliyunOssUploadListener {
  ///
  void onUploading(AliyunOssOnUploadingResponse data);

  ///
  void onUploadSuccess(AliyunOssOnUploadedResponse data);

  ///
  void onUploadError(AliyunOssError error);
}

/// 分片上传监听接口
abstract class AliyunOssMultipartUploadListener {
  ///
  void onMultipartUploading(AliyunOssOnMultipartUploadingResponse data);

  ///
  void onMultipartUploadSuccess(AliyunOssOnMultipartUploadedResponse data);

  ///
  void onMultipartUploadError(AliyunOssError error);
}
