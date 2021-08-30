part of 'aliyun_oss_uploader.dart';

/// 上传项
class AliyunOssUploadItem extends DSUploaderItem {
  /// 构造
  AliyunOssUploadItem({
    required this.bucketName,
    required this.objectKey,
    String? uploadId,
    String? url,
    String? path,
    Uint8List? data,
    bool isImage = true,
    bool isAudio = false,
    bool isVideo = false,
    DSUploaderStatus status = DSUploaderStatus.prepare,
    double progress = 0,
    String? message,
    this.asset,
  })  : uploadId = uploadId ?? _uuid.v4(),
        super(
          url: url,
          path: path,
          data: data,
          isImage: isImage,
          isAudio: isAudio,
          isVideo: isVideo,
          status: status,
          message: message,
          progress: progress,
        );

  /// 仓库名称
  final String bucketName;

  /// 仓库文件名称
  final String objectKey;

  /// 上传唯一标识
  final String uploadId;

  /// 本地资源
  final AssetEntity? asset;

  /// [DSUploaderItem] to [AliyunOssUploadItem]
  AliyunOssUploadItem.toAliyunOssUploadItem({
    required DSUploaderItem item,
    String? uploadId,
    this.asset,
  })  : bucketName = '',
        objectKey = '',
        uploadId = uploadId ?? _uuid.v4(),
        super(
          url: item.url,
          path: item.path,
          data: item.data,
          isImage: item.isImage,
          isAudio: item.isAudio,
          isVideo: item.isVideo,
          status: item.status,
          message: item.message,
          progress: item.progress,
        );

  /// 复制
  AliyunOssUploadItem copyWith({
    String? bucketName,
    String? objectKey,
    String? uploadId,
    String? url,
    String? path,
    Uint8List? data,
    bool? isImage,
    bool? isAudio,
    bool? isVideo,
    DSUploaderStatus? status,
    double? progress,
    String? message,
    AssetEntity? asset,
  }) {
    return AliyunOssUploadItem(
      bucketName: bucketName ?? this.bucketName,
      objectKey: objectKey ?? this.objectKey,
      uploadId: uploadId ?? this.uploadId,
      url: url ?? this.url,
      path: path ?? this.path,
      data: data ?? this.data,
      isImage: isImage ?? this.isImage,
      isAudio: isAudio ?? this.isAudio,
      isVideo: isVideo ?? this.isVideo,
      status: status ?? this.status,
      message: message ?? this.message,
      progress: progress ?? this.progress,
      asset: asset ?? this.asset,
    );
  }

  /// 合并
  AliyunOssUploadItem merge(AliyunOssUploadItem? other) {
    return copyWith(
      bucketName: other?.bucketName,
      objectKey: other?.objectKey,
      uploadId: other?.uploadId,
      url: other?.url,
      path: other?.path,
      data: other?.data,
      isAudio: other?.isAudio,
      isVideo: other?.isVideo,
      status: other?.status,
      message: other?.message,
      progress: other?.progress,
      asset: other?.asset,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is AliyunOssUploadItem &&
        other.bucketName == bucketName &&
        other.objectKey == objectKey &&
        other.uploadId == uploadId &&
        other.url == url &&
        other.path == path &&
        other.data == data &&
        other.isAudio == isAudio &&
        other.isVideo == isVideo &&
        other.status == status &&
        other.message == message &&
        other.progress == progress &&
        other.asset == asset;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      bucketName,
      objectKey,
      uploadId,
      url,
      path,
      data,
      isAudio,
      isVideo,
      status,
      message,
      progress,
      asset,
    ];
    return hashList(values);
  }
}
