// ignore_for_file: use_build_context_synchronously

part of 'aliyun_oss_uploader.dart';

/// 上传回调函数类型
typedef AliyunOssUploaderRenameForObjectKey = String Function(
    AliyunOssUploadItem value);

/// 上传回调函数类型
typedef AliyunOssUploaderUploadCallback = void Function(
    AliyunOssUploadItem value);

/// 控制器
class AliyunOssUploaderController extends GetxController
    with AliyunOssUploadListener {
  /// 构造
  AliyunOssUploaderController({
    this.pickAssetsProps = const AliyunOssUploaderPickAssetsProps(),
    this.pickFromCameraProps = const AliyunOssUploaderPickFromCameraProps(),
    this.uploadPath = 'upload/temp',
    this.renameForObjectKey,
    this.onAliyunUploadError,
    this.onAliyunUploadSuccess,
    this.onAliyunUploading,
  });

  /// 选择相册参数
  final AliyunOssUploaderPickAssetsProps pickAssetsProps;

  /// 拍照参数
  final AliyunOssUploaderPickFromCameraProps pickFromCameraProps;

  /// 上传目录，如upload/temp
  final String uploadPath;

  /// 重命名文件路径
  final AliyunOssUploaderRenameForObjectKey? renameForObjectKey;

  /// 上传错误回调
  final AliyunOssUploaderUploadCallback? onAliyunUploadError;

  /// 上传成功回调
  final AliyunOssUploaderUploadCallback? onAliyunUploadSuccess;

  /// 上传中回调
  final AliyunOssUploaderUploadCallback? onAliyunUploading;

  /// 数据源
  List<AliyunOssUploadItem> get value => _value.value;
  final _value = <AliyunOssUploadItem>[].obs;

  /// 唯一id
  final _uuid = const Uuid().v4;

  /// 总数
  int maxCount = 0;

  /// 是否可添加
  bool get canAdd => value.length < maxCount;

  /// 全部已上传
  bool get allUploaded {
    final _item =
        value.firstWhereOrNull((e) => e.status == DSUploaderStatus.uploading);
    return _item == null;
  }

  /// 是否有上传失败
  bool get hasFailed {
    final _item =
        value.firstWhereOrNull((e) => e.status == DSUploaderStatus.failed);
    return _item != null;
  }

  /// 验证通过，全部成功上传
  bool get isValid => allUploaded && !hasFailed;

  /// 显示添加选项
  void showActionSheet(AliyunOssUploadChangeCallback? callback) {
    DebounceHelper.debounce(
      'AliyunOssUploader showActionSheet',
      () {
        DSActionSheet.show(
          cancelText: '取消',
          actions: const [
            DSActionSheetItem(name: '相册'),
            DSActionSheetItem(name: '拍照'),
          ],
          onSelect: (DSActionSheetItem actionSheetItem, int index) async {
            if (index < 0 || index > 1) {
              return;
            }
            PermissionState? _permission;
            try {
              _permission = await AssetPicker.permissionCheck();
            } catch (error, stackTrace) {
              Logger().debug(
                'showActionSheet permissionCheck',
                error: error,
                stackTrace: stackTrace,
              );
            }
            if (_permission == null) {
              return;
            }
            switch (_permission) {
              case PermissionState.notDetermined:
                return;
              case PermissionState.restricted:
                return;
              case PermissionState.denied:
                return;
              case PermissionState.authorized:
                break;
              case PermissionState.limited:
                break;
            }
            List<AssetEntity> _assets = [];
            final _selected = value.where((e) => e.asset != null);
            final _selectedAssets =
                _selected.map<AssetEntity>((e) => e.asset!).toList();
            if (index == 0) {
              _assets = await AssetPicker.pickAssets(
                    Get.context!,
                    selectedAssets: _selectedAssets,
                    maxAssets: maxCount,
                    pageSize: pickAssetsProps.pageSize,
                    gridThumbSize: pickAssetsProps.gridThumbSize,
                    pathThumbSize: pickAssetsProps.pathThumbSize,
                    gridCount: pickAssetsProps.gridCount,
                    requestType: pickAssetsProps.requestType,
                    previewThumbSize: pickAssetsProps.previewThumbSize,
                    specialPickerType: pickAssetsProps.specialPickerType,
                    themeColor: pickAssetsProps.themeColor,
                    pickerTheme: pickAssetsProps.pickerTheme,
                    sortPathDelegate: pickAssetsProps.sortPathDelegate,
                    textDelegate: pickAssetsProps.textDelegate,
                    filterOptions: pickAssetsProps.filterOptions,
                    specialItemBuilder: pickAssetsProps.specialItemBuilder,
                    loadingIndicatorBuilder:
                        pickAssetsProps.loadingIndicatorBuilder,
                    specialItemPosition: pickAssetsProps.specialItemPosition,
                    allowSpecialItemWhenEmpty:
                        pickAssetsProps.allowSpecialItemWhenEmpty,
                    useRootNavigator: pickAssetsProps.useRootNavigator,
                    routeCurve: pickAssetsProps.routeCurve,
                    routeDuration: pickAssetsProps.routeDuration,
                  ) ??
                  [];
            }
            if (index == 1) {
              final _asset = await CameraPicker.pickFromCamera(
                Get.context!,
                enableRecording: pickFromCameraProps.enableRecording,
                onlyEnableRecording: pickFromCameraProps.onlyEnableRecording,
                enableAudio: pickFromCameraProps.enableAudio,
                enableSetExposure: pickFromCameraProps.enableSetExposure,
                enableExposureControlOnPoint:
                    pickFromCameraProps.enableExposureControlOnPoint,
                enablePinchToZoom: pickFromCameraProps.enablePinchToZoom,
                enablePullToZoomInRecord:
                    pickFromCameraProps.enablePullToZoomInRecord,
                shouldDeletePreviewFile:
                    pickFromCameraProps.shouldDeletePreviewFile,
                shouldLockPortrait: pickFromCameraProps.shouldLockPortrait,
                maximumRecordingDuration:
                    pickFromCameraProps.maximumRecordingDuration,
                theme: pickFromCameraProps.theme,
                cameraQuarterTurns: pickFromCameraProps.cameraQuarterTurns,
                textDelegate: pickFromCameraProps.textDelegate,
                resolutionPreset: pickFromCameraProps.resolutionPreset,
                imageFormatGroup: pickFromCameraProps.imageFormatGroup,
                foregroundBuilder: pickFromCameraProps.foregroundBuilder,
                // onEntitySaving: pickFromCameraProps.onEntitySaving,
                useRootNavigator: pickFromCameraProps.useRootNavigator,
              );
              if (_asset != null) {
                _assets.add(_asset);
              }
            }
            if (_assets.isNotEmpty) {
              final _oldValue = [...value];
              final _list = <AliyunOssUploadItem>[];
              for (final _asset in _assets) {
                final _thumbData = await _asset.thumbData;
                final _value = await _asset.originFile;
                if (_value != null) {
                  final _isImage = _asset.type == AssetType.image;
                  final _isAudio = _asset.type == AssetType.audio;
                  final _isVideo = _asset.type == AssetType.video;
                  final _item =
                      _selected.firstWhereOrNull((e) => e.asset == _asset);
                  if (_item != null) {
                    _oldValue.removeWhere((e) => e.uploadId == _item.uploadId);
                  }
                  _list.add(_item ??
                      AliyunOssUploadItem(
                        objectKey: uploadPath,
                        data: _isImage || _isVideo ? _thumbData : null,
                        path: _value.path,
                        isImage: _isImage,
                        isAudio: _isAudio,
                        isVideo: _isVideo,
                        asset: _asset,
                      ));
                }
              }
              final _newValue = [..._oldValue, ..._list];
              callback?.call(_newValue);
              assignAll(_newValue);
            }
          },
        );
      },
    );
  }

  /// 清除，添加一个
  void assign(AliyunOssUploadItem target) {
    for (final _item in value) {
      cancelUploadByUploadId(_item.uploadId);
    }
    _value.assign(target);
    _upload();
  }

  /// 清除，添加数组
  void assignAll(List<AliyunOssUploadItem> targets) {
    for (final _item in value) {
      final _isUploading = _item.status == DSUploaderStatus.uploading;
      final isOld =
          targets.firstWhereOrNull((e) => e.uploadId == _item.uploadId) == null;
      if (_isUploading && isOld) {
        cancelUploadByUploadId(_item.uploadId);
      }
    }
    _value.assignAll(targets);
    _upload();
  }

  /// 添加
  void add(AliyunOssUploadItem target) {
    _value.add(target);
    _upload();
  }

  /// 添加数据
  void addAll(List<AliyunOssUploadItem> targets) {
    _value.addAll(targets);
    _upload();
  }

  /// 通过uploadId删除
  void removeByUploadId(String uploadId) {
    cancelUploadByUploadId(uploadId);
    _value.removeWhere((e) => e.uploadId == uploadId);
  }

  /// 通过下标删除
  AliyunOssUploadItem removeByIndex(int index) {
    final _item = _value.removeAt(index);
    cancelUploadByUploadId(_item.uploadId);
    return _item;
  }

  /// 通过uploadId取消上传
  void cancelUploadByUploadId(String uploadId) {
    final _item = value.firstWhereOrNull((e) => e.uploadId == uploadId);
    if (_item != null && _item.status == DSUploaderStatus.uploading) {
      try {
        AliyunOssUpload().cancelUpload(
          AliyunOssBaseRequest(uploadId: _item.uploadId),
        );
      } catch (_) {}
    }
  }

  /// 通过uploadId设置上传完成后阿里云链接
  AliyunOssUploadItem? setUploadSuccessByUploadId(
      String uploadId, String remoteUrl) {
    final index = _value.indexWhere((element) => element.uploadId == uploadId);
    if (index >= 0) {
      final item = _value[index]
          .copyWith(url: remoteUrl, status: DSUploaderStatus.successed);
      _value[index] = item;
      return item;
    }
  }

  /// 通过uploadId设置上传状态
  AliyunOssUploadItem? setUploadStatusByUploadId(
      String uploadId, DSUploaderStatus status) {
    final index = _value.indexWhere((element) => element.uploadId == uploadId);
    if (index >= 0) {
      final item = _value[index].copyWith(status: status);
      _value[index] = item;
      return item;
    }
  }

  /// 通过uploadId设置上传进度
  AliyunOssUploadItem? setUploadProgressByUploadId(
      String uploadId, double progress) {
    final index = _value.indexWhere((element) => element.uploadId == uploadId);
    if (index >= 0) {
      final item = _value[index].copyWith(progress: progress);
      _value[index] = item;
      return item;
    }
  }

  /// 清除
  void clear() {
    _value.clear();
  }

  /// 上传
  void _upload() {
    for (final _item in value) {
      if (_item.status == DSUploaderStatus.prepare) {
        try {
          AliyunOssUpload().upload(
            AliyunOssUploadRequest(
              uploadId: _item.uploadId,
              bucketName: _item.bucketName,
              objectKey: renameForObjectKey != null
                  ? renameForObjectKey!(_item)
                  : _item.getUploadPath(),
              filePath: _item.path!,
            ),
          );
          setUploadStatusByUploadId(_item.uploadId, DSUploaderStatus.uploading);
        } catch (_) {}
      }
    }
  }

  /// 上传错误回调
  @override
  void onUploadError(AliyunOssError error) {
    if (error.uploadId != null &&
        value.firstWhereOrNull((e) => e.uploadId == error.uploadId!) != null) {
      final _item =
          setUploadStatusByUploadId(error.uploadId!, DSUploaderStatus.failed);
      if (_item != null) {
        onAliyunUploadError?.call(_item);
      }
    }
  }

  /// 上传成功回调
  @override
  void onUploadSuccess(AliyunOssOnUploadedResponse data) {
    if (data.remoteUrl != null) {
      final _item = setUploadSuccessByUploadId(data.uploadId, data.remoteUrl!);
      if (_item != null) {
        onAliyunUploadSuccess?.call(_item);
      }
    }
  }

  /// 上传中回调
  @override
  void onUploading(AliyunOssOnUploadingResponse data) {
    final _item = setUploadProgressByUploadId(
        data.uploadId, data.totalByteSent / data.totalBytesExpectedToSend);
    if (_item != null) {
      onAliyunUploading?.call(_item);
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
    return other is AliyunOssUploaderController && other._uuid == _uuid;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[_uuid];
    return hashList(values);
  }

  ///
  @override
  void dispose() {
    super.dispose();
    clear();
  }
}
