part of 'aliyun_oss_uploader.dart';

const _uuid = Uuid();

///
class AliyunOssUploadItemModel {
  ///
  AliyunOssUploadItemModel({
    required this.bucketName,
    required this.objectKey,
    required this.filePath,
    this.fileType = AliyunOssUploadItemFileType.other,
    String? uploadId,
    bool uploaded = false,
    double uploadProgress = 0,
    this.remoteUrl,
  })  : uploadId = uploadId ?? _uuid.v4(),
        uploaded = uploaded,
        uploadProgress = uploadProgress;

  // uploaded = (!uploaded || uploadProgress == 0) && remoteUrl != null,
  // uploadProgress = (!uploaded || uploadProgress == 0) && remoteUrl != null
  //     ? 1
  //     : uploadProgress;

  /// 仓库名称
  final String bucketName;

  /// 仓库文件名称
  final String objectKey;

  /// 文件路径
  final String filePath;

  /// 文件类型
  final AliyunOssUploadItemFileType fileType;

  /// 上传唯一标识
  final String uploadId;

  /// 是否上传
  final bool uploaded;

  /// 上传进度 [0-1]
  final double uploadProgress;

  /// 文件网络链接
  final String? remoteUrl;

  /// 复制
  AliyunOssUploadItemModel copyWith({
    String? bucketName,
    String? objectKey,
    String? filePath,
    AliyunOssUploadItemFileType? fileType,
    String? uploadId,
    bool? uploaded,
    double? uploadProgress,
    AssetEntity? entity,
    String? remoteUrl,
  }) {
    return AliyunOssUploadItemModel(
      bucketName: bucketName ?? this.bucketName,
      objectKey: objectKey ?? this.objectKey,
      filePath: filePath ?? this.filePath,
      fileType: fileType ?? this.fileType,
      uploadId: uploadId ?? this.uploadId,
      uploaded: uploaded ?? this.uploaded,
      uploadProgress: uploadProgress ?? this.uploadProgress,
      remoteUrl: remoteUrl ?? this.remoteUrl,
    );
  }

  /// 合并
  AliyunOssUploadItemModel merge(AliyunOssUploadItemModel? other) {
    return copyWith(
      bucketName: other?.bucketName,
      objectKey: other?.objectKey,
      filePath: other?.filePath,
      fileType: other?.fileType,
      uploadId: other?.uploadId,
      uploaded: other?.uploaded,
      uploadProgress: other?.uploadProgress,
      remoteUrl: other?.remoteUrl,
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
    return other is AliyunOssUploadItemModel &&
        other.bucketName == bucketName &&
        other.objectKey == objectKey &&
        other.filePath == filePath &&
        other.fileType == fileType &&
        other.remoteUrl == remoteUrl &&
        other.uploadId == uploadId &&
        other.uploadProgress == uploadProgress &&
        other.uploaded == uploaded;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      bucketName,
      objectKey,
      filePath,
      fileType,
      uploadId,
      uploaded,
      uploadProgress,
      remoteUrl,
    ];
    return hashList(values);
  }
}

///
class AliyunOssUploadList
    extends StateNotifier<List<AliyunOssUploadItemModel>> {
  ///
  AliyunOssUploadList([
    List<AliyunOssUploadItemModel>? list,
  ]) : super(list ?? []);

  ///
  void add(AliyunOssUploadItemModel target) {
    state = [
      ...state,
      target,
    ];
  }

  ///
  void edit(AliyunOssUploadItemModel target) {
    state = [
      for (final item in state)
        if (item.uploaded == target.uploaded) target else item,
    ];
  }

  ///
  void remove(AliyunOssUploadItemModel target) {
    state = state.where((item) => item != target).toList();
  }

  ///
  void setUploaded(AliyunOssUploadItemModel target, {required bool uploaded}) {
    state = [
      for (final item in state)
        if (item.uploaded == target.uploaded)
          target.copyWith(uploaded: uploaded)
        else
          item,
    ];
  }
}
