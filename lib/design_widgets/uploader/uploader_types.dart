/// 上传项
class DSUploaderItem {
  /// 构造
  DSUploaderItem({
    required this.url,
    this.status = DSUploaderStatus.done,
    this.message,
  });

  /// 图片链接
  String url;

  /// 上传状态
  DSUploaderStatus status;

  /// 文字
  String? message;
}

/// 上传状态
enum DSUploaderStatus {
  /// 上传完成
  done,

  /// 上传失败
  failed,

  /// 上传成功
  uploading,
}
