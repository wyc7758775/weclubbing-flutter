import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:wakelock/wakelock.dart';

import 'ali_player_controller.dart';
import 'player_with_controls.dart';

/// 播放器协调器
class AliPlayerProvider extends InheritedWidget {
  /// 构造
  const AliPlayerProvider({
    Key? key,
    required this.controller,
    required this.parent,
    required Widget child,
  }) : super(key: key, child: child);

  /// 控制器
  final AliPlayerController controller;

  /// 父节点
  final AliPlayer parent;

  @override
  bool updateShouldNotify(AliPlayerProvider old) =>
      controller != old.controller;
}

/// 全屏路由构建函数类型
typedef AliPlayerFullscreenRoutePageBuilder = Widget Function(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  AliPlayerProvider controllerProvider,
);

/// 播放器
class AliPlayer extends StatefulWidget {
  /// 构造
  const AliPlayer({
    Key? key,
    required this.controller,
    this.x = 0,
    this.y = 0,
    this.showControlsOnInitialize = true,
    this.showControls = true,
    this.showControlsBottomBar = true,
    this.allowedScreenSleep = true,
    this.isLive = false,
    this.allowFullScreen = true,
    this.systemOverlaysOnEnterFullScreen,
    this.deviceOrientationsOnEnterFullScreen,
    this.systemOverlaysAfterFullScreen = SystemUiOverlay.values,
    this.deviceOrientationsAfterFullScreen = DeviceOrientation.values,
    this.firstFrameImage,
    this.firstFrame,
    this.placeholder,
    this.overlay,
    this.controls,
    this.errorBuilder,
    this.fullscreenRoutePageBuilder,
  }) : super(key: key);

  /// 控制器
  final AliPlayerController controller;

  /// x轴偏移
  final double x;

  /// y轴偏移
  final double y;

  /// 初始化时是否显示控制窗
  final bool showControlsOnInitialize;

  /// 是否显示控制窗
  final bool showControls;

  /// 是否显示控制窗底部条
  final bool showControlsBottomBar;

  /// 是否允许手机息屏
  final bool allowedScreenSleep;

  /// 是否直播
  final bool isLive;

  /// 是否允许全屏
  final bool allowFullScreen;

  ///
  final List<SystemUiOverlay>? systemOverlaysOnEnterFullScreen;

  ///
  final List<DeviceOrientation>? deviceOrientationsOnEnterFullScreen;

  ///
  final List<SystemUiOverlay> systemOverlaysAfterFullScreen;

  ///
  final List<DeviceOrientation> deviceOrientationsAfterFullScreen;

  /// 第一帧，未开始播放、错误时显示
  final String? firstFrameImage;

  /// 第一帧，未开始播放、错误时显示
  final Widget? firstFrame;

  /// 占位
  final Widget? placeholder;

  /// 遮罩
  final Widget? overlay;

  /// 控制窗
  final Widget? controls;

  /// 构建错误
  final Widget Function(BuildContext context, String? errorMessage)?
      errorBuilder;

  /// 构建全屏路由
  final AliPlayerFullscreenRoutePageBuilder? fullscreenRoutePageBuilder;

  /// 上下文
  static AliPlayer of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<AliPlayerProvider>()!
        .parent;
  }

  @override
  _AliPlayerState createState() => _AliPlayerState();
}

class _AliPlayerState extends State<AliPlayer> {
  bool _isFullScreen = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(listener);
  }

  @override
  void dispose() {
    widget.controller.removeListener(listener);
    super.dispose();
  }

  @override
  void didUpdateWidget(AliPlayer oldWidget) {
    if (oldWidget.controller != widget.controller) {
      widget.controller.addListener(listener);
    }
    super.didUpdateWidget(oldWidget);
  }

  Future<void> listener() async {
    if (widget.controller.isFullScreen && !_isFullScreen) {
      _isFullScreen = true;
      await _pushFullScreenWidget(context);
    } else if (!widget.controller.isFullScreen && _isFullScreen) {
      Navigator.of(context, rootNavigator: true).pop();
      _isFullScreen = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AliPlayerProvider(
      controller: widget.controller,
      parent: widget,
      child: const AliPlayerWithControls(),
    );
  }

  Widget _buildFullScreenVideo(
    BuildContext context,
    Animation<double> animation,
    AliPlayerProvider controllerProvider,
  ) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        alignment: Alignment.center,
        color: Colors.black,
        child: controllerProvider,
      ),
    );
  }

  AnimatedWidget _defaultRoutePageBuilder(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    AliPlayerProvider controllerProvider,
  ) {
    return AnimatedBuilder(
      animation: animation,
      builder: (BuildContext context, Widget? child) {
        return _buildFullScreenVideo(context, animation, controllerProvider);
      },
    );
  }

  Widget _fullScreenRoutePageBuilder(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) {
    final controllerProvider = AliPlayerProvider(
      controller: widget.controller,
      parent: widget,
      child: const AliPlayerWithControls(),
    );

    if (widget.fullscreenRoutePageBuilder == null) {
      return _defaultRoutePageBuilder(
          context, animation, secondaryAnimation, controllerProvider);
    }
    return widget.fullscreenRoutePageBuilder!(
        context, animation, secondaryAnimation, controllerProvider);
  }

  Future<dynamic> _pushFullScreenWidget(BuildContext context) async {
    final TransitionRoute<void> route = PageRouteBuilder<void>(
      pageBuilder: _fullScreenRoutePageBuilder,
    );

    onEnterFullScreen();

    if (!widget.allowedScreenSleep) {
      Wakelock.enable();
    }

    await Navigator.of(context, rootNavigator: true).push(route);

    _isFullScreen = false;
    widget.controller.exitFullScreen();

    if (!widget.allowedScreenSleep) {
      Wakelock.disable();
    }

    SystemChrome.setEnabledSystemUIOverlays(
        widget.systemOverlaysAfterFullScreen);
    SystemChrome.setPreferredOrientations(
        widget.deviceOrientationsAfterFullScreen);

    widget.controller.resetView();
  }

  void onEnterFullScreen() {
    final videoWidth = widget.controller.currentTrackInfo?.videoWidth ?? 0;
    final videoHeight = widget.controller.currentTrackInfo?.videoHeight ?? 0;

    if (widget.systemOverlaysOnEnterFullScreen != null) {
      SystemChrome.setEnabledSystemUIOverlays(
          widget.systemOverlaysOnEnterFullScreen!);
    }

    if (widget.deviceOrientationsOnEnterFullScreen != null) {
      SystemChrome.setPreferredOrientations(
          widget.deviceOrientationsOnEnterFullScreen!);
    } else {
      final isLandscapeVideo = videoWidth > videoHeight;
      final isPortraitVideo = videoWidth < videoHeight;
      if (isLandscapeVideo) {
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]);
      } else if (isPortraitVideo) {
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
        ]);
      } else {
        SystemChrome.setPreferredOrientations(DeviceOrientation.values);
      }
    }
  }
}
