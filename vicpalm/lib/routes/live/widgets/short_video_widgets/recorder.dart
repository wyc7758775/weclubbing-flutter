// ignore_for_file: implementation_imports
import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:com_weclubbing_vicpalm/commons/router/observer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/src/internals/extensions.dart';
import 'package:wechat_camera_picker/src/internals/methods.dart';
import 'package:wechat_camera_picker/src/widgets/circular_progress_bar.dart';
import 'package:wechat_camera_picker/src/widgets/exposure_point_widget.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'recorder_viewer.dart';

const Color _lockedColor = Colors.amber;
const Duration _kRouteDuration = Duration(milliseconds: 300);

/// 在查看器中保存图片时的回调
typedef LiveShortVideoRecorderEntitySaveCallback = Future<void> Function(
  BuildContext context,
  AssetEntity file,
);

/// 拍摄照片过程中的自定义错误处理
typedef LiveShortVideoRecorderErrorHandler = void Function(
  Object error,
  StackTrace? stackTrace,
);

/// 短视频-录制组件
class LiveShortVideoRecorder extends StatefulWidget {
  ///
  const LiveShortVideoRecorder({
    Key? key,
    this.enableAudio = true,
    this.enableSetExposure = true,
    this.enableExposureControlOnPoint = true,
    this.enablePinchToZoom = true,
    this.enablePullToZoomInRecord = true,
    this.shouldDeletePreviewFile = false,
    this.shouldAutoPreviewVideo = false,
    this.shouldPreviewVideoLoop = false,
    this.maximumRecordingDuration = const Duration(seconds: 60),
    this.resolutionPreset = ResolutionPreset.high,
    this.imageFormatGroup = ImageFormatGroup.jpeg,
    this.preferredLensDirection = CameraLensDirection.back,
    this.cameraQuarterTurns = 0,
    this.foregroundBuilder,
    this.onEntitySaving,
    this.onError,
  }) : super(key: key);

  /// 摄像机视图顺时针旋转次数，每次90度
  final int cameraQuarterTurns;

  /// 选择器录像时是否需要录制声音
  final bool enableAudio;

  /// 用户是否可以在界面上通过点击设定曝光点
  final bool enableSetExposure;

  /// 用户是否可以根据已经设置的曝光点调节曝光度
  final bool enableExposureControlOnPoint;

  /// 用户是否可以在界面上双指缩放相机对焦
  final bool enablePinchToZoom;

  /// 用户是否可以在录制视频时上拉缩放
  final bool enablePullToZoomInRecord;

  /// 返回页面时是否删除预览文件
  final bool shouldDeletePreviewFile;

  /// 在预览时是否直接播放视频
  final bool shouldAutoPreviewVideo;

  /// 在预览时是否循环播放视频
  final bool shouldPreviewVideoLoop;

  /// 录制视频最长时长
  /// 默认为 60 秒，可以使用 `null` 来设置无限制的视频录制
  final Duration? maximumRecordingDuration;

  /// 相机的分辨率预设
  final ResolutionPreset resolutionPreset;

  /// 输出图像的格式描述
  final ImageFormatGroup imageFormatGroup;

  /// 首次使用相机时首选的镜头方向，通常是前置或后置。
  final CameraLensDirection preferredLensDirection;

  /// 覆盖在相机预览上方的前景构建
  final Widget Function(CameraValue)? foregroundBuilder;

  /// 预览点击确定回调
  final LiveShortVideoRecorderEntitySaveCallback? onEntitySaving;

  /// 错误回调
  final LiveShortVideoRecorderErrorHandler? onError;

  @override
  LiveShortVideoRecorderState createState() => LiveShortVideoRecorderState();
}

///
class LiveShortVideoRecorderState extends State<LiveShortVideoRecorder>
    with WidgetsBindingObserver, RouteAware {
  /// 检测是否开始录制的时长 (200毫秒)
  final Duration recordDetectDuration = const Duration(milliseconds: 200);

  /// 最后一次手动聚焦的点坐标
  final ValueNotifier<Offset?> _lastExposurePoint =
      ValueNotifier<Offset?>(null);

  /// 当前曝光模式
  final ValueNotifier<ExposureMode> _exposureMode =
      ValueNotifier<ExposureMode>(ExposureMode.auto);

  /// 曝光组件是否显示
  final ValueNotifier<bool> _isExposureModeDisplays =
      ValueNotifier<bool>(false);

  /// 当前相机实例的控制器
  CameraController get controller => _controller!;
  CameraController? _controller;

  /// 可用的相机实例
  List<CameraDescription> cameras = [];

  /// 当前曝光值
  final ValueNotifier<double> _currentExposureOffset = ValueNotifier<double>(0);

  /// 最大可用曝光值
  double _maxAvailableExposureOffset = 0;

  /// 最小可用曝光值
  double _minAvailableExposureOffset = 0;

  /// 最大可用缩放值
  double _maxAvailableZoom = 1;

  /// 最小可用缩放值
  double _minAvailableZoom = 1;

  /// 屏幕上的触摸点计数
  int _pointers = 0;

  /// 当前缩放值
  double _currentZoom = 1;

  /// 基础缩放值
  double _baseZoom = 1;

  /// 当前相机的索引。默认为0
  int currentCameraIndex = 0;

  /// 拍照按钮是否需要执行动画
  /// 当长按拍照按钮时，会进入准备录制视频的状态，此时需要执行动画。
  bool isShootingButtonAnimate = false;

  /// 用于控制上次手动聚焦点显示的计时器
  Timer? _exposurePointDisplayTimer;

  Timer? _exposureModeDisplayTimer;

  /// 用于检测是否开始录制的计时器
  /// 当拍摄按钮开始执行动画时，定时器会同时启动。时长超过检测时长时，定时器完成。
  Timer? _recordDetectTimer;

  /// 用于录制视频倒计时的计时器
  /// 当录像时间达到了最大时长，将通过定时器停止录像。
  /// 但如果录像时间没有限制，定时器将不会起作用。
  Timer? _recordCountdownTimer;

  //////////////////////////////////////////////////////////////////////////////

  /// 在仅允许拍照时不需要启用音频
  bool get enableAudio => widget.enableAudio;

  /// 是否需要为 iOS 的录制视频执行准备操作
  bool get shouldPrepareForVideoRecording => enableAudio && Platform.isIOS;

  /// 是否开启曝光
  bool get enableSetExposure => widget.enableSetExposure;

  /// 用户是否可以根据已经设置的曝光点调节曝光度
  bool get enableExposureControlOnPoint => widget.enableExposureControlOnPoint;

  /// 用户是否可以在界面上双指缩放相机对焦
  bool get enablePinchToZoom => widget.enablePinchToZoom;

  /// 返回页面时是否删除预览文件
  bool get enablePullToZoomInRecord => widget.enablePullToZoomInRecord;

  /// 返回页面时是否删除预览文件
  bool get shouldDeletePreviewFile => widget.shouldDeletePreviewFile;

  /// 在预览时是否直接播放视频
  bool get shouldAutoPreviewVideo => widget.shouldAutoPreviewVideo;

  /// 在预览时是否循环播放视频
  bool get shouldPreviewVideoLoop => widget.shouldPreviewVideoLoop;

  /// 录制视频最长时长
  /// 默认为 15 秒，可以使用 `null` 来设置无限制的视频录制
  Duration? get maximumRecordingDuration => widget.maximumRecordingDuration;

  /// 录像是否有限制的时长
  bool get isRecordingRestricted => maximumRecordingDuration != null;

  /// 获取当前相机实例
  CameraDescription get currentCamera => cameras.elementAt(currentCameraIndex);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance?.addObserver(this);

    Future<void>.delayed(_kRouteDuration, () {
      if (mounted) {
        initCameras();
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routerObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void dispose() {
    WidgetsBinding.instance?.removeObserver(this);
    routerObserver.unsubscribe(this);
    controller.dispose();
    _controller?.dispose();
    _currentExposureOffset.dispose();
    _lastExposurePoint.dispose();
    _exposureMode.dispose();
    _isExposureModeDisplays.dispose();
    _exposurePointDisplayTimer?.cancel();
    _exposureModeDisplayTimer?.cancel();
    _recordDetectTimer?.cancel();
    _recordCountdownTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // App state changed before we got the chance to initialize.
    if (_controller == null || !controller.value.isInitialized) {
      return;
    }
    if (state == AppLifecycleState.inactive) {
      controller.dispose();
    } else if (state == AppLifecycleState.resumed) {
      initCameras(currentCamera);
    }
  }

  /// 跳转到下一页
  @override
  void didPushNext() {
    controller.pausePreview();
  }

  /// 跳转当前页
  @override
  void didPopNext() {
    controller.resumePreview();
  }

  /// 根据 [constraints] 获取相机预览适用的缩放。
  double _effectiveCameraScale(
    BoxConstraints constraints,
    CameraController controller,
  ) {
    Size size = constraints.biggest;
    if (widget.cameraQuarterTurns % 2 != 0) {
      size = size.flipped;
    }
    double scale = size.aspectRatio * controller.value.aspectRatio;
    if (scale < 1) {
      scale = 1 / scale;
    }
    return scale;
  }

  /// 初始化相机实例
  void initCameras([CameraDescription? cameraDescription]) {
    final CameraController? _c = _controller;
    safeSetState(() {
      _maxAvailableZoom = 1;
      _minAvailableZoom = 1;
      _currentZoom = 1;
      _baseZoom = 1;
      _controller = null;
      _exposureModeDisplayTimer?.cancel();
      _exposurePointDisplayTimer?.cancel();
      _lastExposurePoint.value = null;
      if (_currentExposureOffset.value != 0) {
        _currentExposureOffset.value = 0;
      }
    });
    SchedulerBinding.instance?.addPostFrameCallback((_) async {
      await _c?.dispose();
      if (cameraDescription == null) {
        cameras = await availableCameras();
      }
      if (cameraDescription == null && (cameras.isEmpty)) {
        handleErrorWithHandler(
          CameraException(
            'No CameraDescription found.',
            'No cameras are available in the controller.',
          ),
          widget.onError,
        );
      }

      final int preferredIndex = cameras.indexWhere(
        (CameraDescription e) =>
            e.lensDirection == widget.preferredLensDirection,
      );
      final int index;
      if (preferredIndex != -1 && _c == null) {
        index = preferredIndex;
        currentCameraIndex = preferredIndex;
      } else {
        index = currentCameraIndex;
      }
      _controller = CameraController(
        cameraDescription ?? cameras[index],
        widget.resolutionPreset,
        enableAudio: enableAudio,
        imageFormatGroup: widget.imageFormatGroup,
      )..addListener(() {
          if (controller.value.hasError) {
            handleErrorWithHandler(
              CameraException(
                'CameraController exception',
                controller.value.errorDescription,
              ),
              widget.onError,
            );
          }
        });

      try {
        await controller.initialize();
        if (shouldPrepareForVideoRecording) {
          await controller.prepareForVideoRecording();
        }
        Future.wait(<Future<void>>[
          (() async => _maxAvailableExposureOffset =
              await controller.getMaxExposureOffset())(),
          (() async => _minAvailableExposureOffset =
              await controller.getMinExposureOffset())(),
          (() async =>
              _maxAvailableZoom = await controller.getMaxZoomLevel())(),
          (() async =>
              _minAvailableZoom = await controller.getMinZoomLevel())(),
        ]);
      } catch (e) {
        handleErrorWithHandler(e, widget.onError);
      } finally {
        safeSetState(() {});
      }
    });
  }

  /// 切换相机的方法
  /// 按顺序切换相机。当达到相机数量时从头开始。
  void switchCameras() {
    ++currentCameraIndex;
    if (currentCameraIndex == cameras.length) {
      currentCameraIndex = 0;
    }
    initCameras(currentCamera);
  }

  /// 从相册选择视频
  Future<void> pickVideo() async {
    try {
      final _assets = await AssetPicker.pickAssets(
        context,
        maxAssets: 1,
        requestType: RequestType.video,
      );
      if (_assets != null && _assets.isNotEmpty) {
        final _asset = _assets.first;
        final _originFile = await _asset.originFile;
        if (_originFile != null && _originFile.path.isNotEmpty) {
          pushToViewer(XFile(_originFile.path));
        }
      }
    } catch (_) {}
  }

  /// 缩放方法
  Future<void> zoom(double scale) async {
    final double _zoom = (_baseZoom * scale)
        .clamp(_minAvailableZoom, _maxAvailableZoom)
        .toDouble();
    if (_zoom == _currentZoom) {
      return;
    }
    _currentZoom = _zoom;

    await controller.setZoomLevel(_currentZoom);
  }

  /// 处理缩放开始的手势
  void _handleScaleStart(ScaleStartDetails details) {
    _baseZoom = _currentZoom;
  }

  /// 处理双指缩放更新
  Future<void> _handleScaleUpdate(ScaleUpdateDetails details) async {
    if (_pointers != 2) {
      return;
    }

    zoom(details.scale);
  }

  void _restartPointDisplayTimer() {
    _exposurePointDisplayTimer?.cancel();
    _exposurePointDisplayTimer = Timer(const Duration(seconds: 5), () {
      _lastExposurePoint.value = null;
    });
  }

  void _restartModeDisplayTimer() {
    _exposureModeDisplayTimer?.cancel();
    _exposureModeDisplayTimer = Timer(const Duration(seconds: 2), () {
      _isExposureModeDisplays.value = false;
    });
  }

  /// 设置曝光模式
  void switchExposureMode() {
    if (_exposureMode.value == ExposureMode.auto) {
      _exposureMode.value = ExposureMode.locked;
    } else {
      _exposureMode.value = ExposureMode.auto;
    }
    _exposurePointDisplayTimer?.cancel();
    if (_exposureMode.value == ExposureMode.auto) {
      _exposurePointDisplayTimer = Timer(const Duration(seconds: 5), () {
        _lastExposurePoint.value = null;
      });
    }
    controller.setExposureMode(_exposureMode.value);
    _restartModeDisplayTimer();
  }

  /// 通过点击点的 [details] 设置曝光和对焦。
  Future<void> setExposureAndFocusPoint(
    TapUpDetails details,
    BoxConstraints constraints,
  ) async {
    _isExposureModeDisplays.value = false;
    if (details.globalPosition.dy < constraints.maxHeight / 12 ||
        details.globalPosition.dy > constraints.maxHeight / 12 * 11) {
      return;
    }
    realDebugPrint(
      'Setting new exposure point ('
      'x: ${details.globalPosition.dx}, '
      'y: ${details.globalPosition.dy}'
      ')',
    );
    _lastExposurePoint.value = Offset(
      details.globalPosition.dx,
      details.globalPosition.dy,
    );
    _restartPointDisplayTimer();
    _currentExposureOffset.value = 0;
    if (_exposureMode.value == ExposureMode.locked) {
      await controller.setExposureMode(ExposureMode.auto);
      _exposureMode.value = ExposureMode.auto;
    }
    controller.setExposurePoint(
      _lastExposurePoint.value!.scale(
        1 / constraints.maxWidth,
        1 / constraints.maxHeight,
      ),
    );
    if (controller.value.focusPointSupported == true) {
      controller.setFocusPoint(
        _lastExposurePoint.value!.scale(
          1 / constraints.maxWidth,
          1 / constraints.maxHeight,
        ),
      );
    }
  }

  /// 使用曝光控制器更新曝光值
  void updateExposureOffset(double value) {
    if (value == _currentExposureOffset.value) {
      return;
    }
    _currentExposureOffset.value = value;
    controller.setExposureOffset(value);
    if (!_isExposureModeDisplays.value) {
      _isExposureModeDisplays.value = true;
    }
    _restartModeDisplayTimer();
    _restartPointDisplayTimer();
  }

  /// 当 [shootingButton] 触发了长按，初始化一个定时器来实现时间检测。如果长按时间
  /// 达到了 [recordDetectDuration] 且定时器未被销毁，则开始录制视频。
  void recordDetection() {
    _recordDetectTimer = Timer(recordDetectDuration, () {
      startRecordingVideo();
      safeSetState(() {});
    });
    setState(() {
      isShootingButtonAnimate = true;
    });
  }

  /// 设置拍摄文件路径并开始录制视频
  Future<void> startRecordingVideo() async {
    if (!controller.value.isRecordingVideo) {
      controller.startVideoRecording().then((dynamic _) {
        safeSetState(() {});
        if (isRecordingRestricted) {
          _recordCountdownTimer = Timer(maximumRecordingDuration!, () {
            stopRecordingVideo();
          });
        }
      }).catchError((Object e) {
        realDebugPrint('Error when start recording video: $e');
        if (controller.value.isRecordingVideo) {
          controller.stopVideoRecording().catchError((Object e) {
            realDebugPrint(
              'Error when stop recording video after an error start: $e',
            );
            stopRecordingVideo();
          });
        }
        handleErrorWithHandler(e, widget.onError);
      });
    }
  }

  /// 停止录制视频
  Future<void> stopRecordingVideo() async {
    void _handleError() {
      _recordCountdownTimer?.cancel();
      isShootingButtonAnimate = false;
      safeSetState(() {});
    }

    if (controller.value.isRecordingVideo) {
      controller.stopVideoRecording().then(pushToViewer).catchError((Object e) {
        realDebugPrint('Error when stop recording video: $e');
        realDebugPrint('Try to initialize a new CameraController...');
        initCameras();
        _handleError();
        handleErrorWithHandler(e, widget.onError);
      }).whenComplete(() {
        isShootingButtonAnimate = false;
        safeSetState(() {});
      });
      return;
    }
    _handleError();
  }

  ///
  Future<void> pushToViewer(XFile file) async {
    LiveShortVideoRecorderViewer.pushToViewer(
      context,
      pickerState: this,
      previewXFile: file,
      shouldDeletePreviewFile: shouldDeletePreviewFile,
      shouldAutoPreviewVideo: shouldAutoPreviewVideo,
      shouldPreviewVideoLoop: shouldPreviewVideoLoop,
      onEntitySaving: widget.onEntitySaving,
      onError: widget.onError,
    );
  }

  /// 点击
  GestureTapCallback? get onTap {
    if (_controller?.value.isRecordingVideo == true) {
      return stopRecordingVideo;
    }
    return () {
      startRecordingVideo();
      setState(() {
        isShootingButtonAnimate = true;
      });
    };
  }

  /// 拍摄的提示文字
  Widget tipsTextWidget(CameraController? controller) {
    return AnimatedOpacity(
      duration: recordDetectDuration,
      opacity: controller?.value.isRecordingVideo == true ? 0 : 1,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 20.0,
        ),
        child: Text(
          '点击开始录制',
          style: context.t15.color_white(context),
        ),
      ),
    );
  }

  /// 拍照操作区
  /// 该区域显示在屏幕下方中间。
  Widget shootingActions(
    BuildContext context,
    CameraController? controller,
    BoxConstraints constraints,
  ) {
    return SizedBox(
      height: 118,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Expanded(child: Center(child: switchCamerasButton)),
          Expanded(child: Center(child: shootingButton(constraints))),
          Expanded(child: Center(child: pickVideoButton)),
        ],
      ),
    );
  }

  /// 切换相机的按钮
  Widget get switchCamerasButton {
    return _initializeWrapper(
      builder: (CameraValue v, __) {
        if (v.isRecordingVideo) {
          return const SizedBox.shrink();
        }
        return GestureDetector(
          onTap: switchCameras,
          child: Icon(
            Icons.flip_camera_ios_outlined,
            size: 30,
            color: context.color_white,
          ),
        );
      },
    );
  }

  /// 选择视频的按钮
  Widget get pickVideoButton {
    return _initializeWrapper(
      builder: (CameraValue v, __) {
        if (v.isRecordingVideo) {
          return const SizedBox.shrink();
        }
        return GestureDetector(
          onTap: pickVideo,
          child: Icon(
            Icons.photo_size_select_actual_outlined,
            size: 30,
            color: context.color_white,
          ),
        );
      },
    );
  }

  /// 拍照按钮
  Widget shootingButton(BoxConstraints constraints) {
    const Size outerSize = Size.square(115);
    const Size innerSize = Size.square(82);
    return Listener(
      behavior: HitTestBehavior.opaque,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox.fromSize(
          size: outerSize,
          child: Stack(
            children: <Widget>[
              Center(
                child: AnimatedContainer(
                  duration: kThemeChangeDuration,
                  width: isShootingButtonAnimate
                      ? outerSize.width
                      : innerSize.width,
                  height: isShootingButtonAnimate
                      ? outerSize.height
                      : innerSize.height,
                  padding: EdgeInsets.all(isShootingButtonAnimate ? 41 : 11),
                  decoration: BoxDecoration(
                    color: context.color_white.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: context.color_white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              _initializeWrapper(
                isInitialized: () =>
                    controller.value.isRecordingVideo && isRecordingRestricted,
                builder: (_, __) => CircularProgressBar(
                  duration: maximumRecordingDuration!,
                  outerRadius: outerSize.width,
                  ringsColor: context.color_primary,
                  ringsWidth: 2.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _exposureSlider(
    ExposureMode mode,
    double size,
    double height,
    double gap,
  ) {
    final bool isLocked = mode == ExposureMode.locked;
    final Color? color = isLocked ? _lockedColor : context.color_white;

    Widget _line() {
      return ValueListenableBuilder<bool>(
        valueListenable: _isExposureModeDisplays,
        builder: (_, bool value, Widget? child) => AnimatedOpacity(
          duration: _kRouteDuration,
          opacity: value ? 1 : 0,
          child: child,
        ),
        child: Center(child: Container(width: 1, color: color)),
      );
    }

    return ValueListenableBuilder<double>(
      valueListenable: _currentExposureOffset,
      builder: (_, double exposure, __) {
        final double _effectiveTop = (size + gap) +
            (_minAvailableExposureOffset.abs() - exposure) *
                (height - size * 3) /
                (_maxAvailableExposureOffset - _minAvailableExposureOffset);
        final double _effectiveBottom = height - _effectiveTop - size;
        return Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Positioned.fill(
              top: _effectiveTop + gap,
              child: _line(),
            ),
            Positioned.fill(
              bottom: _effectiveBottom + gap,
              child: _line(),
            ),
            Positioned(
              top: (_minAvailableExposureOffset.abs() - exposure) *
                  (height - size * 3) /
                  (_maxAvailableExposureOffset - _minAvailableExposureOffset),
              child: Transform.rotate(
                angle: exposure,
                child: Icon(
                  Icons.wb_sunny_outlined,
                  size: size,
                  color: color,
                ),
              ),
            ),
            Positioned.fill(
              top: -10,
              bottom: -10,
              child: RotatedBox(
                quarterTurns: 3,
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Opacity(
                    opacity: 0,
                    child: Slider(
                      value: exposure,
                      min: _minAvailableExposureOffset,
                      max: _maxAvailableExposureOffset,
                      onChanged: updateExposureOffset,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  /// The area widget for the last exposure point that user manually set.
  /// 用户手动设置的曝光点的区域显示
  Widget _focusingAreaWidget(BoxConstraints constraints) {
    Widget _buildControl(double size, double height) {
      const double _verticalGap = 3;
      return ValueListenableBuilder<ExposureMode>(
        valueListenable: _exposureMode,
        builder: (_, ExposureMode mode, __) {
          final bool isLocked = mode == ExposureMode.locked;
          return Column(
            children: <Widget>[
              ValueListenableBuilder<bool>(
                valueListenable: _isExposureModeDisplays,
                builder: (_, bool value, Widget? child) => AnimatedOpacity(
                  duration: _kRouteDuration,
                  opacity: value ? 1 : 0,
                  child: child,
                ),
                child: GestureDetector(
                  onTap: switchExposureMode,
                  child: SizedBox.fromSize(
                    size: Size.square(size),
                    child: Icon(
                      isLocked ? Icons.lock_rounded : Icons.lock_open_rounded,
                      size: size,
                      color: isLocked ? _lockedColor : null,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: _verticalGap),
              Expanded(
                child: _exposureSlider(mode, size, height, _verticalGap),
              ),
              const SizedBox(height: _verticalGap),
              SizedBox.fromSize(size: Size.square(size)),
            ],
          );
        },
      );
    }

    Widget _buildFromPoint(Offset point) {
      const double _controllerWidth = 20;
      final double _pointWidth = constraints.maxWidth / 5;
      final double _exposureControlWidth =
          enableExposureControlOnPoint ? _controllerWidth : 0;
      final double _width = _pointWidth + _exposureControlWidth + 2;

      final bool _shouldReverseLayout = point.dx > constraints.maxWidth / 4 * 3;

      final double _effectiveLeft = math.min(
        constraints.maxWidth - _width,
        math.max(0, point.dx - _width / 2),
      );
      final double _effectiveTop = math.min(
        constraints.maxHeight - _pointWidth * 3,
        math.max(0, point.dy - _pointWidth * 3 / 2),
      );

      return Positioned(
        left: _effectiveLeft,
        top: _effectiveTop,
        width: _width,
        height: _pointWidth * 3,
        child: Row(
          textDirection:
              _shouldReverseLayout ? TextDirection.rtl : TextDirection.ltr,
          children: <Widget>[
            ExposurePointWidget(
              key: ValueKey<int>(DateTime.now().millisecondsSinceEpoch),
              size: _pointWidth,
              color: context.color_white,
            ),
            if (enableExposureControlOnPoint) const SizedBox(width: 2),
            if (enableExposureControlOnPoint)
              SizedBox.fromSize(
                size: Size(_exposureControlWidth, _pointWidth * 3),
                child: _buildControl(_controllerWidth, _pointWidth * 3),
              ),
          ],
        ),
      );
    }

    return ValueListenableBuilder<Offset?>(
      valueListenable: _lastExposurePoint,
      builder: (_, Offset? point, __) {
        if (point == null) {
          return const SizedBox.shrink();
        }
        return _buildFromPoint(point);
      },
    );
  }

  /// 用于手动设置曝光点的 [GestureDetector]
  Widget _exposureDetectorWidget(
    BuildContext context,
    BoxConstraints constraints,
  ) {
    return Positioned.fill(
      child: GestureDetector(
        onTapUp: (TapUpDetails d) => setExposureAndFocusPoint(d, constraints),
        behavior: HitTestBehavior.translucent,
        child: const SizedBox.expand(),
      ),
    );
  }

  Widget _cameraPreview(
    BuildContext context, {
    required DeviceOrientation orientation,
    required BoxConstraints constraints,
  }) {
    Widget _preview = Listener(
      onPointerDown: (_) => _pointers++,
      onPointerUp: (_) => _pointers--,
      child: GestureDetector(
        onScaleStart: enablePinchToZoom ? _handleScaleStart : null,
        onScaleUpdate: enablePinchToZoom ? _handleScaleUpdate : null,
        // Enabled cameras switching by default if we have multiple cameras.
        onDoubleTap: cameras.length > 1 ? switchCameras : null,
        child: CameraPreview(controller),
      ),
    );

    if (currentCamera.lensDirection == CameraLensDirection.front) {
      _preview = Transform(
        transform: Matrix4.rotationY(math.pi),
        alignment: Alignment.center,
        child: _preview,
      );
    }

    _preview = RotatedBox(
      quarterTurns: -widget.cameraQuarterTurns,
      child: Transform.scale(
        scale: _effectiveCameraScale(constraints, controller),
        child: Center(child: _preview),
      ),
    );
    return _preview;
  }

  Widget _initializeWrapper({
    required Widget Function(CameraValue, Widget?) builder,
    bool Function()? isInitialized,
    Widget? child,
  }) {
    if (_controller != null) {
      return ValueListenableBuilder<CameraValue>(
        valueListenable: controller,
        builder: (_, CameraValue value, Widget? w) {
          return isInitialized?.call() ?? value.isInitialized
              ? builder(value, w)
              : const SizedBox.shrink();
        },
        child: child,
      );
    }
    return const SizedBox.shrink();
  }

  Widget _cameraBuilder({
    required BuildContext context,
    required CameraValue value,
    required BoxConstraints constraints,
  }) {
    return RepaintBoundary(
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: _cameraPreview(
              context,
              orientation: value.deviceOrientation,
              constraints: constraints,
            ),
          ),
          if (widget.foregroundBuilder != null)
            Positioned.fill(child: widget.foregroundBuilder!(value)),
        ],
      ),
    );
  }

  Widget _contentBuilder(BoxConstraints constraints) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Column(
          children: <Widget>[
            const Spacer(),
            tipsTextWidget(_controller),
            shootingActions(context, _controller, constraints),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Material(
        color: context.color_black,
        child: RotatedBox(
          quarterTurns: widget.cameraQuarterTurns,
          child: LayoutBuilder(
            builder: (BuildContext c, BoxConstraints constraints) => Stack(
              fit: StackFit.expand,
              alignment: Alignment.center,
              children: <Widget>[
                _initializeWrapper(
                  builder: (CameraValue value, __) {
                    if (value.isInitialized) {
                      return _cameraBuilder(
                        context: c,
                        value: value,
                        constraints: constraints,
                      );
                    }
                    return const SizedBox.expand();
                  },
                ),
                if (enableSetExposure) _exposureDetectorWidget(c, constraints),
                _initializeWrapper(
                  builder: (_, __) => _focusingAreaWidget(constraints),
                ),
                _contentBuilder(constraints),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
