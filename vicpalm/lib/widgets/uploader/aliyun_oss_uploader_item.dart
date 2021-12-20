part of 'aliyun_oss_uploader.dart';

/// 上传项
class AliyunOssUploaderItem extends DSUploaderItem {
  /// 构造
  AliyunOssUploaderItem({
    String? bucketName,
    this.objectRoot = 'upload',
    this.objectKey = 'temp',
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

  /// 仓库根目录
  final String? objectRoot;

  /// 仓库上传目录
  final String? objectKey;

  /// 自定义文件名.后缀
  final String? uploadName;

  /// 上传唯一标识
  final String uploadId;

  /// 本地资源
  final AssetEntity? asset;

  /// 获取上传路径，仓库名+文件名
  ///
  /// 参数
  ///
  /// [useLocalFileName] : [bool] - 是否使用本地文件名称及后缀，默认否
  /// [ext] : [String] - 文件后缀不存在，使用默认后缀tmp
  ///
  /// 返回
  ///
  /// [String] - /上传目录/文件名称.后缀
  ///
  /// 默认返回
  /// /upload/temp/年/月/日/时/分/秒/用户id_时间戳_随机数.文件后缀
  ///
  String getUploadPath({
    bool useLocalFileName = false,
    String ext = 'tmp',
  }) {
    String _uploadPath = '';
    if (path == null) {
      return _uploadPath;
    }
    // 文件名称.后缀
    final _localFileNameAndExt = path!.split('/').last;
    // [文件名称][后缀]
    final _localFileNameAndExtArr = _localFileNameAndExt.split('.');
    // [文件名称]
    final _localFileName = _localFileNameAndExtArr.first;
    // 后缀
    final _localFileExt = _localFileNameAndExtArr.last.toLowerCase();
    // 后缀或者tmp
    final _ext = _localFileExt.isNotEmpty ? _localFileExt : ext;
    // 使用本地文件名称及后缀
    if (useLocalFileName && _localFileNameAndExt.isNotEmpty) {
      _uploadPath = '$_localFileName.$_ext';
    } else {
      // 时间目录
      final _timeStr = DateTime.now().format(format: 'yyyy/MM/dd/HH/mm/ss');
      // 用户id或随机6位数字
      final _idStr = Get.find<UserController>().userId ?? randomAlphaNumeric(6);
      // 毫秒时间戳
      final _timestampStr = DateTime.now().millisecondsSinceEpoch;
      // 随机6位数字
      final _ramdomStr = randomAlphaNumeric(6);
      if (uploadName != null) {
        // 自定义文件名.后缀
        // 合并时间目录
        _uploadPath = '$_timeStr/$uploadName';
        // 无文件后缀时，添加后缀
        if (!uploadName!.split('/').last.contains('.')) {
          _uploadPath += '.$_ext';
        }
      } else {
        // 默认
        _uploadPath = '$_timeStr/${_idStr}_${_timestampStr}_$_ramdomStr.$_ext';
      }
    }
    // 仓库目录
    String _objectPath = '';
    // 合并仓库根目录
    if (objectRoot != null && objectRoot!.isNotEmpty) {
      _objectPath += objectRoot!;
    }
    // 合并仓库上传目录
    if (objectKey != null && objectKey!.isNotEmpty) {
      _objectPath += '/$objectKey';
    }
    // 合并上传目录
    if (_objectPath.isNotEmpty) {
      _uploadPath = '$_objectPath/$_uploadPath';
    }
    // 去除多余符号
    _uploadPath = _uploadPath.replaceAll('//', '/').replaceAll('..', '.');
    // 添加 / 前缀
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
        objectRoot = '',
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
    String? objectRoot,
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
      objectRoot: objectRoot ?? this.objectRoot,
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
      objectRoot: other?.objectRoot,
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
        other.objectRoot == objectRoot &&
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
      objectRoot,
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
