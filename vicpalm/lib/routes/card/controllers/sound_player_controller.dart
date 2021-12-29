import 'dart:io';
import 'dart:typed_data';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/router/observer.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_sound_lite/flutter_sound.dart';
import 'package:logger/logger.dart' as logger;
import 'package:permission_handler/permission_handler.dart';

/// 名片音乐控制器
class CardSoundController extends GetxController
    with WidgetsBindingObserver, RouteAware {
  static const _tag = 'CardSoundController';

  /// 构造
  CardSoundController();

  @override
  void onInit() {
    super.onInit();
    _init();
  }

  @override
  void onClose() {
    super.onClose();
    _close();
  }

  /// 音频格式
  final _codec = Codec.defaultCodec;

  /// 播放控制器
  FlutterSoundPlayer? _player =
      FlutterSoundPlayer(logLevel: logger.Level.nothing);

  /// 播放控制器是否初始化
  bool get isInit => _isInit.value && _player != null;

  /// 播放控制器是否初始化
  Rx<bool> get isInitValue => _isInit;
  final _isInit = false.obs;

  /// 是否播放中
  bool get playing => _playing.value;

  /// 是否播放中
  Rx<bool> get playingValue => _playing;
  final _playing = false.obs;

  void _setPlaying() {
    if (isInit) {
      _playing(_player!.isPlaying);
    }
  }

  /// 是否循环播放，默认循环播放
  bool get loop => _loop;
  bool _loop = true;

  /// 设置是否循环播放
  void setLoop(bool value) {
    _loop = value;
  }

  /// 初始化
  Future<void> _init() async {
    WidgetsBinding.instance!.addObserver(this);
    try {
      _player!
          .openAudioSession(focus: AudioFocus.requestFocusAndStopOthers)
          .then((value) {
        _isInit(true);
      });
    } catch (error, stackTrace) {
      Logger().debug(
        'init',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 关闭
  Future<void> _close() async {
    WidgetsBinding.instance!.removeObserver(this);
    unsubscribeRouter();
    if (!_player!.isStopped) {
      stop();
    }
    try {
      _player!.closeAudioSession();
      _player = null;
    } catch (error, stackTrace) {
      Logger().debug(
        'close',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 开始播放
  Future<void> start({
    String? localPath,
    String? remotePath,
  }) async {
    final status = await Permission.microphone.request();
    if (status != PermissionStatus.granted &&
        status != PermissionStatus.limited) {
      return;
    }
    if (isInit) {
      try {
        if (!_player!.isStopped) {
          await stop();
        }
        Uint8List? _data;
        if (localPath != null) {
          final _file = File(localPath);
          if (await _file.exists()) {
            _data = await _file.readAsBytes();
          }
        }
        if (_data != null || (remotePath != null && remotePath.isNotEmpty)) {
          _debugPrint('start');
          await _player!.startPlayer(
            fromURI: _data != null && _data.isNotEmpty ? null : remotePath,
            fromDataBuffer: _data,
            codec: _codec,
            whenFinished: () {
              // 循环播放
              if (loop) {
                start(
                  localPath: localPath,
                  remotePath: remotePath,
                );
              }
            },
          );
          _setPlaying();
        }
      } catch (error, stackTrace) {
        Logger().debug(
          'start',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
  }

  /// 暂停播放
  Future<void> pause() async {
    if (isInit) {
      _debugPrint('pause');
      try {
        await _player!.pausePlayer();
        _setPlaying();
      } catch (error, stackTrace) {
        Logger().debug(
          'pause',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
  }

  /// 恢复播放
  Future<void> resume() async {
    if (isInit) {
      _debugPrint('resume');
      try {
        await _player!.resumePlayer();
        _setPlaying();
      } catch (error, stackTrace) {
        Logger().debug(
          'resume',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
  }

  /// 切换锁
  bool _toggling = false;

  /// 切换播放
  Future<void> toggle() async {
    if (_toggling) {
      return;
    }
    _debugPrint('toggle');
    _toggling = true;
    if (playing) {
      await pause();
    } else {
      await resume();
    }
    _toggling = false;
  }

  /// 停止播放
  Future<void> stop() async {
    if (isInit) {
      _debugPrint('stop');
      try {
        await _player!.stopPlayer();
        _setPlaying();
      } catch (error, stackTrace) {
        Logger().debug(
          'stop',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
  }

  /// 是否在前台
  bool _activeLifecycle = true;

  /// 是否上一次播放状态
  bool _oldPlaying = false;

  /// 是否当前路由
  bool isCurrentRoute = true;

  void _activePause() {
    if (_activeLifecycle) {
      _activeLifecycle = false;
      _oldPlaying = playing;
      pause();
    }
  }

  void _activeResume() {
    if (!_activeLifecycle) {
      _activeLifecycle = true;
      if (_oldPlaying) {
        resume();
      }
    }
  }

  /// 前后台切换监听
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!isCurrentRoute) {
      return;
    }
    switch (state) {
      case AppLifecycleState.inactive: // 处于这种状态的应用程序应该假设它们可能在任何时候暂停。
      case AppLifecycleState.paused: // 界面不可见，后台
      case AppLifecycleState.detached: // APP结束时调用
        _activePause();
        break;
      case AppLifecycleState.resumed: //从后台切换前台，界面可见
        _activeResume();
        break;
    }
  }

  /// 是否已绑定路由
  bool _isSubscribeRouter = false;

  /// 绑定路由
  void subscribeRouter(BuildContext context) {
    if (_isSubscribeRouter) {
      return;
    }
    _isSubscribeRouter = true;
    routerObserver.subscribe(this, ModalRoute.of(context)!);
  }

  /// 解绑路由
  void unsubscribeRouter() {
    routerObserver.unsubscribe(this);
  }

  /// 跳转到下一页
  @override
  void didPushNext() {
    isCurrentRoute = false;
    _activePause();
  }

  /// 跳转当前页
  @override
  void didPopNext() {
    isCurrentRoute = true;
    _activeResume();
  }

  /// 打印
  void _debugPrint(String v) {
    debugPrint('$_tag $v');
  }
}
