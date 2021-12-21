part of 'aliyun_oss_uploader.dart';

/// 显示添加选项
Future<List<AssetEntity>> showAliyunOssUploaderActionSheet({
  AliyunOssUploaderPickAssetsProps pickAssetsProps =
      const AliyunOssUploaderPickAssetsProps(),
  AliyunOssUploaderPickFromCameraProps pickFromCameraProps =
      const AliyunOssUploaderPickFromCameraProps(),
}) async {
  final _completer = Completer<List<AssetEntity>>();
  List<AssetEntity> _assets = [];

  DSActionSheet.show(
    cancelText: '取消',
    actions: const [
      DSActionSheetItem(name: '相册'),
      DSActionSheetItem(name: '拍照'),
    ],
    onSelect: (DSActionSheetItem actionSheetItem, int index) async {
      if (index < 0 || index > 1) {
        _completer.complete([]);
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
        _completer.complete([]);
        return;
      }
      switch (_permission) {
        case PermissionState.notDetermined:
        case PermissionState.restricted:
        case PermissionState.denied:
          DSToast.show(text: '无权限访问');
          _completer.complete([]);
          return;
        case PermissionState.authorized:
          break;
        case PermissionState.limited:
          break;
      }
      try {
        if (index == 0) {
          _assets = await AssetPicker.pickAssets(
                Get.context!,
                selectedAssets: pickAssetsProps.selectedAssets,
                maxAssets: pickAssetsProps.maxAssets,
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
      } catch (_) {}
      _completer.complete(_assets);
    },
  );

  return _completer.future;
}
