part of 'aliyun_oss_uploader.dart';

//// 选择相册参数
class AliyunOssUploaderPickAssetsProps {
  /// 构造
  const AliyunOssUploaderPickAssetsProps({
    // this.selectedAssets,
    // this.maxAssets = 9,
    this.pageSize = 80,
    this.gridThumbSize = 200,
    this.pathThumbSize = 80,
    this.gridCount = 4,
    this.requestType = RequestType.all,
    this.previewThumbSize,
    this.specialPickerType,
    this.themeColor,
    this.pickerTheme,
    this.sortPathDelegate,
    this.textDelegate,
    this.filterOptions,
    this.specialItemBuilder,
    this.loadingIndicatorBuilder,
    this.specialItemPosition = SpecialItemPosition.none,
    this.allowSpecialItemWhenEmpty = false,
    this.useRootNavigator = true,
    this.routeCurve = Curves.easeIn,
    this.routeDuration = const Duration(milliseconds: 300),
  });

  ///
  // final List<AssetEntity>? selectedAssets;

  ///
  // final int maxAssets;

  ///
  final int pageSize;

  ///
  final int gridThumbSize;

  ///
  final int pathThumbSize;

  ///
  final int gridCount;

  ///
  final RequestType requestType;

  ///
  final List<int>? previewThumbSize;

  ///
  final SpecialPickerType? specialPickerType;

  ///
  final Color? themeColor;

  ///
  final ThemeData? pickerTheme;

  ///
  final SortPathDelegate<AssetPathEntity>? sortPathDelegate;

  ///
  final AssetsPickerTextDelegate? textDelegate;

  ///
  final FilterOptionGroup? filterOptions;

  ///
  final WidgetBuilder? specialItemBuilder;

  ///
  final IndicatorBuilder? loadingIndicatorBuilder;

  ///
  final SpecialItemPosition specialItemPosition;

  ///
  final bool allowSpecialItemWhenEmpty;

  ///
  final bool useRootNavigator;

  ///
  final Curve routeCurve;

  ///
  final Duration routeDuration;
}

/// 拍照参数
class AliyunOssUploaderPickFromCameraProps {
  ///
  const AliyunOssUploaderPickFromCameraProps({
    this.enableRecording = false,
    this.onlyEnableRecording = false,
    this.enableAudio = true,
    this.enableSetExposure = true,
    this.enableExposureControlOnPoint = true,
    this.enablePinchToZoom = true,
    this.enablePullToZoomInRecord = true,
    this.shouldDeletePreviewFile = false,
    // this.shouldLockPortrait = true,
    this.maximumRecordingDuration = const Duration(seconds: 15),
    this.theme,
    this.cameraQuarterTurns = 0,
    this.textDelegate,
    this.resolutionPreset = ResolutionPreset.max,
    this.imageFormatGroup = ImageFormatGroup.unknown,
    this.foregroundBuilder,
    // this.onEntitySaving,
    this.useRootNavigator = true,
  });

  ///
  final bool enableRecording;

  ///
  final bool onlyEnableRecording;

  ///
  final bool enableAudio;

  ///
  final bool enableSetExposure;

  ///
  final bool enableExposureControlOnPoint;

  ///
  final bool enablePinchToZoom;

  ///
  final bool enablePullToZoomInRecord;

  ///
  final bool shouldDeletePreviewFile;

  ///
  // final bool shouldLockPortrait;

  ///
  final Duration maximumRecordingDuration;

  ///
  final ThemeData? theme;

  ///
  final int cameraQuarterTurns;

  ///
  final CameraPickerTextDelegate? textDelegate;

  ///
  final ResolutionPreset resolutionPreset;

  ///
  final ImageFormatGroup imageFormatGroup;

  ///
  final Widget Function(CameraValue)? foregroundBuilder;

  ///
  // final EntitySaveCallback? onEntitySaving;

  ///
  final bool useRootNavigator;
}
