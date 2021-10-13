part of 'uploader.dart';

/// 外层
typedef DSUploaderItemWrapperBuilder = Widget Function(
    BuildContext context, Widget child);

/// 上传项
class DSUploaderItem {
  /// 构造
  const DSUploaderItem({
    this.url,
    this.path,
    this.data,
    this.isImage = true,
    this.isAudio = false,
    this.isVideo = false,
    this.status = DSUploaderStatus.successed,
    this.message,
    this.progress = 1,
  });

  /// 图片链接
  final String? url;

  /// 图片路径
  final String? path;

  /// 图片二进制数据
  final Uint8List? data;

  /// 是否图片
  final bool isImage;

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

// /// 复制
// DSUploaderItem copyWith({
//   String? url,
//   String? path,
//   Uint8List? data,
//   bool? isImage,
//   bool? isAudio,
//   bool? isVideo,
//   DSUploaderStatus? status,
//   String? message,
//   double? progress,
// }) {
//   return DSUploaderItem(
//     url: url ?? this.url,
//     path: path ?? this.path,
//     data: data ?? this.data,
//     isImage: isImage ?? this.isImage,
//     isAudio: isAudio ?? this.isAudio,
//     isVideo: isVideo ?? this.isVideo,
//     status: status ?? this.status,
//     message: message ?? this.message,
//     progress: progress ?? this.progress,
//   );
// }
//
// /// 合并
// DSUploaderItem merge(DSUploaderItem? other) {
//   return copyWith(
//     url: other?.url,
//     path: other?.path,
//     data: other?.data,
//     isImage: other?.isImage,
//     isAudio: other?.isAudio,
//     isVideo: other?.isVideo,
//     status: other?.status,
//     message: other?.message,
//     progress: other?.progress,
//   );
// }
//
// @override
// bool operator ==(Object other) {
//   if (identical(this, other)) {
//     return true;
//   }
//   if (other.runtimeType != runtimeType) {
//     return false;
//   }
//   return other is DSUploaderItem &&
//       other.url == url &&
//       other.path == path &&
//       other.data == data &&
//       other.isImage == isImage &&
//       other.isAudio == isAudio &&
//       other.isVideo == isVideo &&
//       other.status == status &&
//       other.message == message &&
//       other.progress == progress;
// }
//
// @override
// int get hashCode {
//   final List<Object?> values = <Object?>[
//     url,
//     path,
//     data,
//     isImage,
//     isAudio,
//     isVideo,
//     status,
//     message,
//     progress,
//   ];
//   return hashList(values);
// }
}

/// 上传状态
enum DSUploaderStatus {
  /// 上传完成
  successed,

  /// 上传失败
  failed,

  /// 上传中
  uploading,

  /// 准备上传
  prepare,
}
