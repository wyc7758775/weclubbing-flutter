import 'dart:async';
import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/foundation.dart';
import 'package:nanoid/nanoid.dart';

import 'listeners.dart';
import 'models/error.dart';
import 'models/request.dart';
import 'models/response.dart';
import 'upload.dart';

/// 上传状态
enum AliyunOssUploadStatus {
  /// 上传完成
  successed,

  /// 上传失败
  failed,

  /// 上传中
  uploading,

  /// 准备上传
  prepare,
}

/// 上传项
class AliyunOssUploadItem {
  /// 构造
  AliyunOssUploadItem({
    this.bucketName = '',
    this.objectRoot = 'upload',
    this.objectKey = 'temp',
    this.personKey,
    String? uploadId,
    this.url,
    this.path,
    this.status = AliyunOssUploadStatus.prepare,
    this.error,
    this.progress = 0,
  }) : uploadId = uploadId ?? nanoid(10);

  /// 仓库名称
  final String bucketName;

  /// 仓库根目录
  final String objectRoot;

  /// 仓库上传目录
  final String objectKey;

  /// 用户标识
  final String? personKey;

  /// 上传唯一标识
  final String uploadId;

  /// 网络链接
  final String? url;

  /// 路径
  final String? path;

  /// 上传状态
  final AliyunOssUploadStatus status;

  /// 错误
  final AliyunOssError? error;

  /// 上传进度 0-1
  final double progress;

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
      final _timeStr = formatDate(
        DateTime.now(),
        [yyyy, '/', mm, '/', dd, '/', HH, '/', ss, '/', mm],
      );
      // 用户id或随机6位数字
      final _idStr = personKey ?? customAlphabet('123456', 6);
      // 毫秒时间戳
      final _timestampStr = DateTime
          .now()
          .millisecondsSinceEpoch;
      // 随机6位数字
      final _ramdomStr = customAlphabet('123456', 6);
      // 默认
      _uploadPath = '$_timeStr/${_idStr}_${_timestampStr}_$_ramdomStr.$_ext';
    }
    // 仓库目录
    String _objectPath = '';
    // 合并仓库根目录
    if (objectRoot.isNotEmpty) {
      _objectPath += objectRoot;
    }
    // 合并仓库上传目录
    if (objectKey.isNotEmpty) {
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

  /// 复制
  AliyunOssUploadItem copyWith({
    String? bucketName,
    String? objectRoot,
    String? objectKey,
    String? personKey,
    String? uploadName,
    String? uploadId,
    String? url,
    String? path,
    AliyunOssUploadStatus? status,
    double? progress,
    AliyunOssError? error,
  }) {
    return AliyunOssUploadItem(
      bucketName: bucketName ?? this.bucketName,
      objectRoot: objectRoot ?? this.objectRoot,
      objectKey: objectKey ?? this.objectKey,
      personKey: personKey ?? this.personKey,
      uploadId: uploadId ?? this.uploadId,
      url: url ?? this.url,
      path: path ?? this.path,
      status: status ?? this.status,
      error: error ?? this.error,
      progress: progress ?? this.progress,
    );
  }

  /// 合并
  AliyunOssUploadItem merge(AliyunOssUploadItem? other) {
    return copyWith(
      bucketName: other?.bucketName,
      objectRoot: other?.objectRoot,
      objectKey: other?.objectKey,
      personKey: other?.personKey,
      uploadId: other?.uploadId,
      url: other?.url,
      path: other?.path,
      status: other?.status,
      error: other?.error,
      progress: other?.progress,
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
        other.objectRoot == objectRoot &&
        other.objectKey == objectKey &&
        other.personKey == personKey &&
        other.uploadId == uploadId &&
        other.url == url &&
        other.path == path &&
        other.status == status &&
        other.error == error &&
        other.progress == progress;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      bucketName,
      objectRoot,
      objectKey,
      personKey,
      uploadId,
      url,
      path,
      status,
      error,
      progress,
    ];
    return hashList(values);
  }
}

/// 重命名文件路径函数类型
typedef AliyunOssUploaderResolvePath = String Function(
    AliyunOssUploadItem value);

/// 控制器
class AliyunOssUploadController extends ValueNotifier<List<AliyunOssUploadItem>>
    with AliyunOssUploadListener {
  /// 构造
  AliyunOssUploadController({
    this.resolvePath,
  }) : super([]) {
    AliyunOssUpload().addUploadListener(this);
  }

  /// 重命名文件路径
  final AliyunOssUploaderResolvePath? resolvePath;

  /// 唯一id
  final _uniqueId = nanoid(10);

  /// 变化流
  Stream<AliyunOssUploadItem> get uploadProgressStream =>
      _streamController.stream;
  final _streamController = StreamController<AliyunOssUploadItem>();

  /// 全部已上传
  bool get allUploaded {
    final _item = value
        .firstWhereOrNull((e) => e.status == AliyunOssUploadStatus.uploading);
    return _item == null;
  }

  /// 是否有上传失败
  bool get hasFailed {
    final _item =
    value.firstWhereOrNull((e) => e.status == AliyunOssUploadStatus.failed);
    return _item != null;
  }

  /// 验证通过，全部成功上传
  bool get isValid => allUploaded && !hasFailed;

  /// 清除，添加一个
  void assign(AliyunOssUploadItem v) {
    for (final _item in value) {
      cancelUploadByUploadId(_item.uploadId);
    }
    value.clear();
    value.add(v);
    notifyListeners();
    _upload();
  }

  /// 清除，添加数组
  void assignAll(List<AliyunOssUploadItem> v) {
    for (final _item in value) {
      final _isUploading = _item.status == AliyunOssUploadStatus.uploading;
      final isOld =
          v.firstWhereOrNull((e) => e.uploadId == _item.uploadId) == null;
      if (_isUploading && isOld) {
        cancelUploadByUploadId(_item.uploadId);
      }
    }
    value.clear();
    value.addAll(v);
    notifyListeners();
    _upload();
  }

  /// 添加
  void add(AliyunOssUploadItem v) {
    value.add(v);
    notifyListeners();
    _upload();
  }

  /// 添加数据
  void addAll(List<AliyunOssUploadItem> v) {
    value.addAll(v);
    notifyListeners();
    _upload();
  }

  /// 通过uploadId删除
  void removeByUploadId(String uploadId) {
    cancelUploadByUploadId(uploadId);
    value.removeWhere((e) => e.uploadId == uploadId);
    notifyListeners();
  }

  /// 通过下标删除
  AliyunOssUploadItem removeByIndex(int index) {
    final _item = value.removeAt(index);
    notifyListeners();
    cancelUploadByUploadId(_item.uploadId);
    return _item;
  }

  /// 清除
  void clear() {
    value.clear();
    notifyListeners();
  }

  /// 通过uploadId取消上传
  void cancelUploadByUploadId(String uploadId) {
    final _item = value.firstWhereOrNull((e) => e.uploadId == uploadId);
    if (_item != null && _item.status == AliyunOssUploadStatus.uploading) {
      try {
        AliyunOssUpload().cancelUpload(
          AliyunOssBaseRequest(uploadId: _item.uploadId),
        );
      } catch (_) {}
    }
  }

  /// 通过uploadId设置上传完成后阿里云链接
  AliyunOssUploadItem? _setUploadSuccessByUploadId(String uploadId,
      String remoteUrl,) {
    final index = value.indexWhere((element) => element.uploadId == uploadId);
    if (index >= 0) {
      final item = value[index]
          .copyWith(url: remoteUrl, status: AliyunOssUploadStatus.successed);
      value[index] = item;
      notifyListeners();
      return item;
    }
  }

  /// 通过uploadId设置上传状态
  AliyunOssUploadItem? _setUploadStatusByUploadId(String uploadId,
      AliyunOssUploadStatus status) {
    final index = value.indexWhere((element) => element.uploadId == uploadId);
    if (index >= 0) {
      final item = value[index].copyWith(status: status);
      value[index] = item;
      notifyListeners();
      return item;
    }
  }

  /// 通过uploadId设置上传进度
  AliyunOssUploadItem? _setUploadProgressByUploadId(String uploadId,
      double progress) {
    final index = value.indexWhere((element) => element.uploadId == uploadId);
    if (index >= 0) {
      final item = value[index].copyWith(progress: progress);
      value[index] = item;
      notifyListeners();
      return item;
    }
  }

  /// 上传
  void _upload() {
    bool _hasUpload = false;
    final _newValue = <AliyunOssUploadItem>[];
    for (final _item in value) {
      AliyunOssUploadItem _newItem = _item;
      if (_item.status == AliyunOssUploadStatus.prepare) {
        _hasUpload = true;
        _newItem = _item.copyWith(status: AliyunOssUploadStatus.uploading);
        try {
          AliyunOssUpload().upload(
            AliyunOssUploadRequest(
              uploadId: _item.uploadId,
              bucketName: _item.bucketName,
              objectKey: resolvePath != null
                  ? resolvePath!(_item)
                  : _item.getUploadPath(),
              filePath: _item.path!,
            ),
          );
        } catch (_) {}
      }
      _newValue.add(_newItem);
    }
    if (_hasUpload) {
      assignAll(_newValue);
    }
  }

  /// 上传错误回调
  @override
  void onUploadError(AliyunOssError error) {
    if (error.uploadId != null &&
        value.firstWhereOrNull((e) => e.uploadId == error.uploadId!) != null) {
      final _item = _setUploadStatusByUploadId(
          error.uploadId!, AliyunOssUploadStatus.failed);
      if (_item != null) {
        _streamController.add(_item);
      }
    }
  }

  /// 上传成功回调
  @override
  void onUploadSuccess(AliyunOssOnUploadedResponse data) {
    if (data.remoteUrl != null) {
      final _item = _setUploadSuccessByUploadId(data.uploadId, data.remoteUrl!);
      if (_item != null) {
        _streamController.add(_item);
      }
    }
  }

  /// 上传中回调
  @override
  void onUploading(AliyunOssOnUploadingResponse data) {
    final _item = _setUploadProgressByUploadId(
        data.uploadId, data.totalByteSent / data.totalBytesExpectedToSend);
    if (_item != null) {
      _streamController.add(_item);
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is AliyunOssUploadController && other._uniqueId == _uniqueId;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[_uniqueId];
    return hashList(values);
  }

  /// 销毁
  @override
  void dispose() {
    super.dispose();
    AliyunOssUpload().removeUploadListener(this);
    _streamController.close();
    value.clear();
  }
}
