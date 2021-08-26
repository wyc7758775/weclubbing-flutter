part of 'uploader.dart';

/// 外层
typedef DSUploaderItemWrapperBuilder = Widget Function(
    BuildContext context, Widget child );

/// 上传项
class DSUploaderItem {
  /// 构造
  const DSUploaderItem({
    this.url,
    this.path,
    this.isAudio = false,
    this.isVideo = false,
    this.status = DSUploaderStatus.done,
    this.message,
    this.progress = 1,
    this.wrapperBuilder,
  });

  /// 图片链接
  final String? url;

  /// 图片路径
  final String? path;

  /// 是否音频
  final bool isAudio;

  /// 是否视频
  final bool isVideo;

  /// 上传状态
  final DSUploaderStatus status;

  /// 文字
  final String? message;

  /// 上传进度
  final double progress;

  /// 外层
  final DSUploaderItemWrapperBuilder? wrapperBuilder;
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
