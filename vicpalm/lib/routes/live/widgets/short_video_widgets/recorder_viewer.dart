// ignore_for_file: implementation_imports
import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as path;
import 'package:photo_manager/photo_manager.dart';
import 'package:video_player/video_player.dart';
import 'package:wechat_camera_picker/src/constants/styles.dart';
import 'package:wechat_camera_picker/src/internals/methods.dart';

import 'recorder.dart';

///
class LiveShortVideoRecorderViewer extends StatefulWidget {
  ///
  const LiveShortVideoRecorderViewer({
    Key? key,
    required this.pickerState,
    required this.previewXFile,
    this.shouldDeletePreviewFile = false,
    this.shouldAutoPreviewVideo = false,
    this.shouldPreviewVideoLoop = false,
    this.onEntitySaving,
    this.onError,
  }) : super(key: key);

  /// 选择器的状态实例
  final LiveShortVideoRecorderState pickerState;

  /// 预览文件的 [XFile] 实例
  final XFile previewXFile;

  ///
  final bool shouldDeletePreviewFile;

  /// 是否自动播放视频
  final bool shouldAutoPreviewVideo;

  /// 是否循环播放
  final bool shouldPreviewVideoLoop;

  ///
  final LiveShortVideoRecorderEntitySaveCallback? onEntitySaving;

  ///
  final LiveShortVideoRecorderErrorHandler? onError;

  /// 跳转至选择预览的静态方法
  static Future<AssetEntity?> pushToViewer(
    BuildContext context, {
    required LiveShortVideoRecorderState pickerState,
    required XFile previewXFile,
    bool shouldDeletePreviewFile = false,
    bool shouldAutoPreviewVideo = false,
    bool shouldPreviewVideoLoop = false,
    LiveShortVideoRecorderEntitySaveCallback? onEntitySaving,
    LiveShortVideoRecorderErrorHandler? onError,
  }) {
    return Navigator.of(context).push<AssetEntity?>(
      PageRouteBuilder<AssetEntity?>(
        pageBuilder: (_, __, ___) => LiveShortVideoRecorderViewer(
          pickerState: pickerState,
          previewXFile: previewXFile,
          shouldDeletePreviewFile: shouldDeletePreviewFile,
          shouldAutoPreviewVideo: shouldAutoPreviewVideo,
          shouldPreviewVideoLoop: shouldPreviewVideoLoop,
          onEntitySaving: onEntitySaving,
          onError: onError,
        ),
        transitionsBuilder: (
          BuildContext context,
          Animation<double> animation,
          Animation<double> secondaryAnimation,
          Widget child,
        ) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  _LiveShortVideoRecorderViewerState createState() =>
      _LiveShortVideoRecorderViewerState();
}

class _LiveShortVideoRecorderViewerState
    extends State<LiveShortVideoRecorderViewer> {
  /// 视频播放的控制器
  late final VideoPlayerController videoController =
      VideoPlayerController.file(previewFile);

  /// 控制器是否已初始化
  bool hasLoaded = true;

  /// 初始化视频控制器时是否发生错误
  bool hasErrorWhenInitializing = false;

  /// 播放器是否在播放
  final ValueNotifier<bool> isPlaying = ValueNotifier<bool>(false);

  /// 播放控制器是否在播放
  bool get isControllerPlaying => videoController.value.isPlaying;

  LiveShortVideoRecorderState get pickerState => widget.pickerState;

  XFile get previewXFile => widget.previewXFile;

  /// 通过 [previewXFile] 构建 [File] 实例。
  File get previewFile => File(previewXFile.path);

  bool get shouldDeletePreviewFile => widget.shouldDeletePreviewFile;

  bool get shouldAutoPreviewVideo => widget.shouldAutoPreviewVideo;

  bool get shouldPreviewVideoLoop => widget.shouldPreviewVideoLoop;

  @override
  void initState() {
    super.initState();
    initializeVideoPlayerController();
  }

  @override
  void dispose() {
    /// 部件销毁时移除控制器的监听并销毁控制器。
    videoController.removeListener(videoPlayerListener);
    videoController.pause();
    videoController.dispose();
    super.dispose();
  }

  /// 从资源获取媒体url后初始化，并添加监听。
  Future<void> initializeVideoPlayerController() async {
    try {
      await videoController.initialize();
      videoController.addListener(videoPlayerListener);
      hasLoaded = true;
      if (shouldAutoPreviewVideo) {
        videoController.play();
      }
      if (shouldPreviewVideoLoop) {
        videoController.setLooping(true);
      }
    } catch (e) {
      hasErrorWhenInitializing = true;
      realDebugPrint('Error when initializing video controller: $e');
      handleErrorWithHandler(e, widget.onError);
    } finally {
      if (mounted) {
        setState(() {});
      }
    }
  }

  /// 播放器的监听方法
  void videoPlayerListener() {
    if (isControllerPlaying != isPlaying.value) {
      isPlaying.value = isControllerPlaying;
    }
  }

  /// 播放按钮的回调
  /// 一般来说按钮只切换播放暂停。当视频播放结束时，点击按钮将从头开始播放。
  Future<void> playButtonCallback() async {
    if (isPlaying.value) {
      videoController.pause();
    } else {
      if (videoController.value.duration == videoController.value.position) {
        videoController
          ..seekTo(Duration.zero)
          ..play();
      } else {
        videoController.play();
      }
    }
  }

  ///
  Future<void> createAssetEntityAndPop() async {
    Future<AssetEntity?> saveFuture;

    saveFuture = PhotoManager.editor.saveVideo(
      previewFile,
      title: path.basename(previewFile.path),
    );

    AssetEntity? entity;
    try {
      final PermissionState _ps = await PhotoManager.requestPermissionExtend();
      if (_ps == PermissionState.authorized || _ps == PermissionState.limited) {
        entity = await saveFuture;
        if (shouldDeletePreviewFile && previewFile.existsSync()) {
          previewFile.delete();
        }
        return;
      }
      handleErrorWithHandler(
        StateError(
          'Permission is not fully granted to save the captured file.',
        ),
        widget.onError,
      );
    } catch (e) {
      realDebugPrint('Saving entity failed: $e');
      handleErrorWithHandler(e, widget.onError);
    } finally {
      Navigator.of(context).pop(entity);
      if (entity != null && widget.onEntitySaving != null) {
        await widget.onEntitySaving!(context, entity);
      }
    }
  }

  /// 预览区的返回按钮
  Widget get previewBackButton {
    final _width = MediaQuery.of(context).size.width;
    return InkWell(
      borderRadius: maxBorderRadius,
      onTap: () {
        if (previewFile.existsSync()) {
          previewFile.delete();
        }
        Navigator.of(context).pop();
      },
      child: Container(
        margin: const EdgeInsets.all(10.0),
        width: _width / 15,
        height: _width / 15,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: const Center(
          child: Icon(
            Icons.keyboard_return_rounded,
            color: Colors.black,
            size: 18.0,
          ),
        ),
      ),
    );
  }

  /// 预览区的确认按钮
  Widget get previewConfirmButton {
    return MaterialButton(
      minWidth: 20.0,
      height: 32.0,
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      color: Colors.blue,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3.0),
      ),
      child: const Text(
        '确定',
        style: TextStyle(
          color: Colors.white,
          fontSize: 17.0,
          fontWeight: FontWeight.normal,
        ),
      ),
      onPressed: createAssetEntityAndPop,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  /// A play control button the video playing process.
  /// 控制视频播放的按钮
  Widget get playControlButton {
    return ValueListenableBuilder<bool>(
      valueListenable: isPlaying,
      builder: (_, bool value, Widget? child) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: value ? playButtonCallback : null,
        child: Center(
          child: AnimatedOpacity(
            duration: kThemeAnimationDuration,
            opacity: value ? 0.0 : 1.0,
            child: GestureDetector(
              onTap: playButtonCallback,
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  boxShadow: <BoxShadow>[BoxShadow(color: Colors.black12)],
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  value ? Icons.pause_circle_outline : Icons.play_circle_filled,
                  size: 70.0,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Actions section for the viewer. Including 'back' and 'confirm' button.
  /// 预览的操作区。包括"返回"和"确定"按钮。
  Widget get viewerActions {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 8.0,
          vertical: 20.0,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              children: <Widget>[
                previewBackButton,
                const Spacer(),
              ],
            ),
            Row(
              children: <Widget>[
                const Spacer(),
                previewConfirmButton,
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (hasErrorWhenInitializing) {
      return const Center(
        child: Text(
          '加载失败',
          style: TextStyle(inherit: false),
        ),
      );
    }
    if (!hasLoaded) {
      return const SizedBox.shrink();
    }
    return Material(
      color: Colors.black,
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: Center(
              child: AspectRatio(
                aspectRatio: videoController.value.aspectRatio,
                child: VideoPlayer(videoController),
              ),
            ),
          ),
          viewerActions,
        ],
      ),
    );
  }
}
