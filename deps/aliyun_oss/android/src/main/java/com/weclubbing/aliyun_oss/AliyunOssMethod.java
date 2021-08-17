package com.weclubbing.aliyun_oss;

public class AliyunOssMethod {
  /// AliyunOssClient
  static final String enableLog = "enableLog";
  static final String init = "init";

  /// AliyunOssUpload
  static final String upload = "upload";
  static final String cancelUpload = "cancelUpload";
  static final String initMultipartUpload = "initMultipartUpload";
  static final String multipartUpload = "multipartUpload";
  static final String abortMultipartUpload = "abortMultipartUpload";
  static final String listParts = "listParts";

  /// AliyunOssUploadDelegate
  static final String onUploading = "onUploading";
  static final String onUploadError = "onUploadError";
  static final String onUploadSuccess = "onUploadSuccess";

  static final String onMultipartUploading = "onMultipartUploading";
  static final String onMultipartUploadError = "onMultipartUploadError";
  static final String onMultipartUploadSuccess = "onMultipartUploadSuccess";
}
