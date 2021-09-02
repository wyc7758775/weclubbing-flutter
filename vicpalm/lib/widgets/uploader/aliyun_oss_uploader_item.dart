part of 'aliyun_oss_uploader.dart';

/// 上传项
class AliyunOssUploaderItem extends DSUploaderItem {
  /// 构造
  AliyunOssUploaderItem({
    String? bucketName,
    this.objectKey = 'upload/temp',
    this.uploadName,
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
  })  : bucketName =
            bucketName ?? Get.find<AppController>().ossSts.bucket ?? '',
        uploadId = uploadId ?? _uuid.v4(),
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
  late String bucketName;

  /// 仓库目录
  final String objectKey;

  /// 文件名
  final String? uploadName;

  /// 上传唯一标识
  final String uploadId;

  /// 本地资源
  final AssetEntity? asset;

  /// 获取上传路径，仓库名+文件名
  String getUploadPath({bool useLocalFileName = false, String ext = 'tmp'}) {
    String _uploadPath = '';
    if (path == null) {
      return _uploadPath;
    }
    final _localFileNameAndExt = path!.split('/').last;
    final _localFileNameAndExtArr = _localFileNameAndExt.split('.');
    final _localFileName = _localFileNameAndExtArr.first;
    final _localFileExt = _localFileNameAndExtArr.last.toLowerCase();
    final _ext = _localFileExt.isNotEmpty ? _localFileExt : ext;
    if (useLocalFileName && _localFileNameAndExt.isNotEmpty) {
      _uploadPath = '$objectKey/$_localFileName.$_ext';
    } else {
      final _timeStr = DateTime.now().format(format: 'yyyy/MM/dd/HH/mm/ss');
      final _idStr = Get.find<UserController>().userId ?? randomAlphaNumeric(6);
      final _nameStr = randomAlphaNumeric(6);
      if (uploadName != null) {
        if (uploadName!.split('/').last.contains('.')) {
          _uploadPath = '$_timeStr/$uploadName';
        }
        _uploadPath = '$_timeStr/$uploadName.$_ext';
      } else {
        _uploadPath = '$_timeStr/${_idStr}_$_nameStr.$_ext';
      }
    }
    _uploadPath = '$objectKey/$_uploadPath';
    _uploadPath = _uploadPath.replaceAll('//', '/').replaceAll('..', '.');
    if (_uploadPath.startsWith('/')) {
      _uploadPath = _uploadPath.replaceFirst('/', '');
    }
    return _uploadPath;
  }

  /// [DSUploaderItem] to [AliyunOssUploaderItem]
  AliyunOssUploaderItem.toAliyunOssUploadItem({
    required DSUploaderItem item,
    String? uploadId,
    this.asset,
  })  : bucketName = '',
        objectKey = '',
        uploadName = '',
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
  AliyunOssUploaderItem copyWith({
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
    return AliyunOssUploaderItem(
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
  AliyunOssUploaderItem merge(AliyunOssUploaderItem? other) {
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
    return other is AliyunOssUploaderItem &&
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
