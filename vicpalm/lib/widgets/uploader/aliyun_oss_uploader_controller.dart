// ignore_for_file: use_build_context_synchronously

part of 'aliyun_oss_uploader.dart';

/// 上传回调函数类型
typedef AliyunOssUploaderRenameForObjectKey = String Function(
    AliyunOssUploaderItem value);

/// 上传回调函数类型
typedef AliyunOssUploaderUploadCallback = void Function(
    AliyunOssUploaderItem value);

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

  /// 唯一id
  final _uuid = const Uuid().v4;

  /// 改变项
  final _changedItem = AliyunOssUploaderItem().obs;

  /// 数据源
  List<AliyunOssUploaderItem> get value => _value;
  final _value = <AliyunOssUploaderItem>[].obs;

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

  /// 监听器
  Worker? _workerForChangedItem;
  Worker? _workerForChangedList;

  ///
  @override
  void onInit() {
    super.onInit();
  }

  ///
  @override
  void dispose() {
    unsetCallback();
    clear();
    super.dispose();
  }

  /// 设置回调监听
  void setCallback({
    AliyunOssUploadOnChangeCallback? onChange,
    AliyunOssUploadOnChangeItemCallback? onChangeItem,
    AliyunOssUploadOnChangeCallback? onChangeUploading,
    AliyunOssUploadOnChangeCallback? onChangeSuccess,
    AliyunOssUploadOnChangeCallback? onChangeError,
  }) {
    unsetCallback();
    _workerForChangedList = ever<List<AliyunOssUploaderItem>>(_value, (_) {
      onChange?.call(value);
      if (onChangeUploading != null) {
        final _result =
            value.where((e) => e.status == DSUploaderStatus.uploading).toList();
        if (_result.isNotEmpty) {
          onChangeUploading(_result);
        }
      }
      if (onChangeSuccess != null) {
        final _result =
            value.where((e) => e.status == DSUploaderStatus.successed).toList();
        if (_result.isNotEmpty) {
          onChangeSuccess(_result);
        }
      }
      if (onChangeError != null) {
        final _result =
            value.where((e) => e.status == DSUploaderStatus.failed).toList();
        if (_result.isNotEmpty) {
          onChangeError(_result);
        }
      }
    });
    _workerForChangedItem = ever<AliyunOssUploaderItem>(_changedItem, (item) {
      final _index = value.indexWhere((e) => e.uploadId == item.uploadId);
      if (_index >= 0) {
        onChangeItem?.call(item, _index);
      }
    });
  }

  /// 移除回调监听
  void unsetCallback() {
    if (_workerForChangedItem != null) {
      _workerForChangedItem!.dispose();
      _workerForChangedItem = null;
    }
    if (_workerForChangedList != null) {
      _workerForChangedList!.dispose();
      _workerForChangedList = null;
    }
  }

  /// 显示添加选项
  void showActionSheet() {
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
                // shouldLockPortrait: pickFromCameraProps.shouldLockPortrait,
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
              final _list = <AliyunOssUploaderItem>[];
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
                      AliyunOssUploaderItem(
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
              assignAll(_newValue);
            }
          },
        );
      },
    );
  }

  /// 清除，添加一个
  void assign(AliyunOssUploaderItem target) {
    for (final _item in value) {
      cancelUploadByUploadId(_item.uploadId);
    }
    _value.assign(target);
    _upload();
  }

  /// 清除，添加数组
  void assignAll(List<AliyunOssUploaderItem> targets) {
    for (final _item in value) {
      final _isUploading = _item.status == DSUploaderStatus.uploading;
      final isOld =
          targets.firstWhereOrNull((e) => e.uploadId == _item.uploadId) == null;
      if (_isUploading && isOld) {
        cancelUploadByUploadId(_item.uploadId);
      }
    }
    _value(targets);
    _upload();
  }

  /// 添加
  void add(AliyunOssUploaderItem target) {
    _value.add(target);
    _upload();
  }

  /// 添加数据
  void addAll(List<AliyunOssUploaderItem> targets) {
    _value.addAll(targets);
    _upload();
  }

  /// 通过uploadId删除
  void removeByUploadId(String uploadId) {
    cancelUploadByUploadId(uploadId);
    _value.removeWhere((e) => e.uploadId == uploadId);
  }

  /// 通过下标删除
  AliyunOssUploaderItem removeByIndex(int index) {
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
  AliyunOssUploaderItem? setUploadSuccessByUploadId(
      String uploadId, String remoteUrl) {
    final index = _value.indexWhere((element) => element.uploadId == uploadId);
    if (index >= 0) {
      final item = _value[index]
          .copyWith(url: remoteUrl, status: DSUploaderStatus.successed);
      _value[index] = item;
      _setChangedItem(item);
      return item;
    }
  }

  /// 通过uploadId设置上传状态
  AliyunOssUploaderItem? setUploadStatusByUploadId(
      String uploadId, DSUploaderStatus status) {
    final index = _value.indexWhere((element) => element.uploadId == uploadId);
    if (index >= 0) {
      final item = _value[index].copyWith(status: status);
      _value[index] = item;
      _setChangedItem(item);
      return item;
    }
  }

  /// 通过uploadId设置上传进度
  AliyunOssUploaderItem? setUploadProgressByUploadId(
      String uploadId, double progress) {
    final index = _value.indexWhere((element) => element.uploadId == uploadId);
    if (index >= 0) {
      final item = _value[index].copyWith(progress: progress);
      _value[index] = item;
      _setChangedItem(item);
      return item;
    }
  }

  /// 清除
  void clear() {
    _value.clear();
  }

  /// 上传
  void _upload() {
    bool _hasUpload = false;
    final _newValue = <AliyunOssUploaderItem>[];
    for (final _item in value) {
      AliyunOssUploaderItem _newItem = _item;
      if (_item.status == DSUploaderStatus.prepare) {
        _hasUpload = true;
        _newItem = _item.copyWith(status: DSUploaderStatus.uploading);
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

  /// 设置改变项
  void _setChangedItem(AliyunOssUploaderItem value) {
    _changedItem(value);
  }
}
