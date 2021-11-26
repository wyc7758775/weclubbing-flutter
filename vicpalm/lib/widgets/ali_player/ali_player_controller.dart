import 'dart:async';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:connectivity/connectivity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_aliplayer/flutter_aliplayer.dart';
import 'package:flutter_aliplayer/flutter_aliplayer_factory.dart';
import 'package:path_provider/path_provider.dart';

import 'ali_player.dart';

/// 自定义错误类型
enum _AliPlayerErrorType {
  /// 无网络
  noneNetwork,

  /// 加载失败
  loadFail,

  /// 播放失败
  playFail,
}

/// 是否允许手机流量播放
bool _allowMobileNetwork = false;

/// 播放器控制器
class AliPlayerController extends ChangeNotifier {
  /// 构造
  AliPlayerController({
    required this.url,
    String? playerId,
    this.autoPlay = false,
    this.startAt,
    this.looping = false,
    this.fullScreenByDefault = false,
    this.enableMobileNetworkRemind = true,
    FlutterAliplayer? aliPlayer,
  }) {
    _playerId = playerId ?? 'default';
    if (aliPlayer != null) {
      _playerId = aliPlayer.playerId;
    }
    _aliPlayer = aliPlayer ??
        FlutterAliPlayerFactory.createAliPlayer(playerId: _playerId);
    _setListener();
  }

  /// 拷贝
  AliPlayerController copyWith({
    String? url,
    bool? autoPlay,
    Duration? startAt,
    bool? looping,
    bool? fullScreenByDefault,
    bool? enableMobileNetworkRemind,
  }) {
    return AliPlayerController(
      url: url ?? this.url,
      autoPlay: autoPlay ?? this.autoPlay,
      startAt: startAt ?? this.startAt,
      looping: looping ?? this.looping,
      fullScreenByDefault: fullScreenByDefault ?? this.fullScreenByDefault,
      enableMobileNetworkRemind:
          enableMobileNetworkRemind ?? this.enableMobileNetworkRemind,
    );
  }

  ///
  bool _mount = true;

  /// 网络状态
  ConnectivityResult? connected;

  /// 网络是否已连接
  StreamSubscription<ConnectivityResult>? _connectivitySubscription;

  /// 播放id
  String get playerId => _playerId;
  late String _playerId;

  /// 阿里云播放器控制器
  FlutterAliplayer get aliPlayer => _aliPlayer;
  late FlutterAliplayer _aliPlayer;

  /// 视频链接
  String url;

  /// 是否自动播放
  bool autoPlay;

  /// 开始播放位置
  Duration? startAt;

  /// 是否循环播放
  bool looping;

  /// 是否默认全屏
  bool fullScreenByDefault;

  /// 是否打开手机流量提醒
  bool enableMobileNetworkRemind;

  /// 上下文
  static AliPlayerController of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<AliPlayerProvider>()!
        .controller;
  }

  /// 是否允许手机流量播放
  bool get allowMobileNetwork =>
      !enableMobileNetworkRemind || _allowMobileNetwork;

  /// 播放视图id
  int? _viewId;

  /// 是否出错
  bool get hasError => _hasError;
  bool _hasError = false;

  /// 错误描述
  String get error {
    const _error = '播放失败';
    switch (_errorType) {
      case _AliPlayerErrorType.noneNetwork:
        return '无法连接到网络，请检查网络设置';
      case _AliPlayerErrorType.loadFail:
        return '加载视频失败';
      case _AliPlayerErrorType.playFail:
        return '播放视频失败';
      default:
        return _error;
    }
  }

  /// 错误描述
  _AliPlayerErrorType? _errorType;

  /// 是否初始化完成
  bool get isInitialized => _isInitialized;
  bool _isInitialized = false;

  /// 是否准备完成
  bool get isPrepared => _isPrepared;
  bool _isPrepared = false;

  /// 是否加载中
  bool get isBuffering => _isBuffering;
  bool _isBuffering = false;

  /// 是否播放中
  bool get isPlaying => _isPlaying;
  bool _isPlaying = false;

  /// 跳转进度是否完成
  bool get isSeekCompleted => _isSeekCompleted;
  bool _isSeekCompleted = true;

  /// 是否重新加载中
  bool get isReloading => _isReloading;
  bool _isReloading = false;

  /// 是否已播放完成
  bool get isPlayCompleted => _isPlayCompleted;
  bool _isPlayCompleted = false;

  /// 是否加载中
  bool get isLoading =>
      _isBuffering ||
      (!_isPlaying &&
          !_isPlayCompleted &&
          networkAvailable &&
          !shouldCheckAllowMobileNetwork &&
          (!_isInitialized ||
              !_isPrepared ||
              !_isSeekCompleted ||
              _isReloading));

  /// 是否全屏
  bool get isFullScreen => _isFullScreen;
  bool _isFullScreen = false;

  /// 总时长
  Duration get duration => _duration;
  Duration _duration = Duration.zero;

  /// 当前时长
  Duration get position => _position;
  Duration _position = Duration.zero;

  /// 缓存时长
  Duration get cachedPosition => _cachedPosition;
  Duration _cachedPosition = Duration.zero;

  /// 信息
  AVPMediaInfo? mediaInfo;

  /// 当前轨道信息
  AVPTrackInfo? currentTrackInfo;

  ///
  bool get showControls => _showControls;
  bool _showControls = true;

  ///
  bool get networkAvailable =>
      connected != null && connected != ConnectivityResult.none;

  ///
  bool get shouldCheckAllowMobileNetwork =>
      connected != null &&
      connected == ConnectivityResult.mobile &&
      !allowMobileNetwork;

  bool _checkPlayerIdAndCall(String value, Function? call) {
    final _isSame = playerId == value;
    if (_isSame) {
      call?.call();
    }
    return _isSame;
  }

  /// 设置播放器监听
  Future<void> _setListener() async {
    // 加载状态
    aliPlayer.setOnLoadingStatusListener(
      onLoadingBegin: (playerId) => _checkPlayerIdAndCall(playerId, () {
        debugPrint('aliPlayerController onLoadingBegin: $playerId');
        if (_hasError && _errorType == _AliPlayerErrorType.loadFail) {
          _clearError();
        }
        _isBuffering = true;
        notifyListeners();
      }),
      onLoadingProgress: (percent, netSpeed, playerId) =>
          _checkPlayerIdAndCall(playerId, () {
        debugPrint(
            'aliPlayerController onLoadingProgress: $percent-$netSpeed-$playerId');
        _isBuffering = true;
        notifyListeners();
      }),
      onLoadingEnd: (playerId) => _checkPlayerIdAndCall(playerId, () {
        debugPrint('aliPlayerController onLoadingEnd: $playerId');
        if (_hasError && _errorType == _AliPlayerErrorType.loadFail) {
          _clearError();
        }
        _isBuffering = false;
        notifyListeners();
      }),
    );
    // 准备成功
    aliPlayer
        .setOnPrepared((playerId) => _checkPlayerIdAndCall(playerId, () async {
              debugPrint('aliPlayerController onPrepared: $playerId');
              _clearError();
              _setPrepared();
              _getMediaInfo();
            }));
    // 首帧显示
    aliPlayer
        .setOnRenderingStart((playerId) => _checkPlayerIdAndCall(playerId, () {
              debugPrint('aliPlayerController onRenderingStart: $playerId');
            }));
    // 视频宽高变化
    aliPlayer.setOnVideoSizeChanged(
        (width, height, playerId) => _checkPlayerIdAndCall(playerId, () {
              debugPrint(
                  'aliPlayerController onVideoSizeChanged: $width-$height-$playerId');
            }));
    // 拖动完成
    aliPlayer
        .setOnSeekComplete((playerId) => _checkPlayerIdAndCall(playerId, () {
              debugPrint('aliPlayerController onSeekComplete: $playerId');
              _isSeekCompleted = true;
              notifyListeners();
            }));
    // 播放器状态变化
    aliPlayer.setOnStateChanged((newState, playerId) =>
        _checkPlayerIdAndCall(playerId, () {
          debugPrint('aliPlayerController onStateChanged: $newState-$playerId');
          bool _shouldUpdate = false;
          // 播放状态
          final _playing = newState == FlutterAvpdef.AVPStatus_AVPStatusStarted;
          if (!_isReloading && _playing != _isPlaying) {
            _isBuffering = false;
            _isPlaying = _playing;
            _shouldUpdate = true;
          }
          // 播放停止/完成
          if (!_isPlayCompleted &&
              (newState == FlutterAvpdef.AVPStatus_AVPStatusStopped ||
                  (!looping &&
                      newState ==
                          FlutterAvpdef.AVPStatus_AVPStatusCompletion))) {
            _isBuffering = false;
            _isPlayCompleted = true;
            _shouldUpdate = true;
          }
          if (_shouldUpdate) {
            notifyListeners();
          }
          // 播放失败
          if (newState == FlutterAvpdef.AVPStatus_AVPStatusError) {
            _setError(_AliPlayerErrorType.playFail);
          } else if (_hasError && _errorType == _AliPlayerErrorType.playFail) {
            _clearError();
          }
        }));
    // 播放器事件信息回调，包括 buffer、当前播放进度 等等信息，根据 infoCode 来判断，对应 FlutterAvpdef.infoCode
    aliPlayer.setOnInfo((infoCode, extraValue, extraMsg, playerId) =>
        _checkPlayerIdAndCall(playerId, () {
          // debugPrint('aliPlayerController onInfo: $infoCode-$extraValue-$extraMsg-$playerId');
          bool _shouldUpdate = false;
          // 设置缓存位置
          if (infoCode == FlutterAvpdef.BUFFEREDPOSITION) {
            final _nextCachedPosition = Duration(milliseconds: extraValue);
            if (_nextCachedPosition != _cachedPosition) {
              _cachedPosition = _nextCachedPosition;
              _shouldUpdate = true;
            }
          }
          // 设置当前位置
          if (infoCode == FlutterAvpdef.CURRENTPOSITION && _isPlaying) {
            final _nextPosition = Duration(milliseconds: extraValue);
            if (_nextPosition != _position) {
              _position = _nextPosition;
              _shouldUpdate = true;
            }
          }
          if (_shouldUpdate) {
            notifyListeners();
          }
        }));
    // 播放完成
    aliPlayer.setOnCompletion((playerId) => _checkPlayerIdAndCall(playerId, () {
          debugPrint('aliPlayerController onCompletion: $playerId');
          _isPlayCompleted = true;
          notifyListeners();
        }));
    // 流准备完成
    aliPlayer.setOnTrackReady((playerId) => _checkPlayerIdAndCall(playerId, () {
          debugPrint('aliPlayerController onTrackReady: $playerId');
          _getMediaInfo();
        }));
    // 错误结果
    aliPlayer.setOnError((errorCode, errorExtra, errorMsg, playerId) =>
        _checkPlayerIdAndCall(playerId, () {
          debugPrint(
              'aliPlayerController onError: $errorCode-$errorExtra-$errorMsg-$playerId');
          pause();
          _setError(_AliPlayerErrorType.loadFail);
        }));
    // 截图结果
    aliPlayer
        .setOnSnapShot((path, playerId) => _checkPlayerIdAndCall(playerId, () {
              debugPrint('aliPlayerController onSnapShot: $path-$playerId');
            }));
    // 流切换变化
    aliPlayer.setOnTrackChanged((dynamic value, playerId) =>
        _checkPlayerIdAndCall(playerId, () {
          debugPrint('aliPlayerController onTrackChanged: $value-$playerId');
        }));
    aliPlayer.setOnThumbnailPreparedListener(
      onThumbnailPreparedSuccess: (playerId) =>
          _checkPlayerIdAndCall(playerId, () {
        debugPrint('aliPlayerController onThumbnailPreparedSuccess: $playerId');
      }),
      onThumbnailPreparedFail: (playerId) =>
          _checkPlayerIdAndCall(playerId, () {
        debugPrint('aliPlayerController onThumbnailPreparedFail: $playerId');
      }),
    );
    // 缩略图
    aliPlayer.setOnThumbnailGetListener(
      onThumbnailGetSuccess: (bitmap, range, playerId) =>
          _checkPlayerIdAndCall(playerId, () {
        debugPrint(
            'aliPlayerController onThumbnailGetSuccess: $bitmap-$range-$playerId');
      }),
      onThumbnailGetFail: (playerId) => _checkPlayerIdAndCall(playerId, () {
        debugPrint('aliPlayerController onThumbnailGetFail: $playerId');
      }),
    );
    // 外挂字幕
    aliPlayer.setOnSubtitleExtAdded(
        (trackIndex, url, playerId) => _checkPlayerIdAndCall(playerId, () {
              debugPrint(
                  'aliPlayerController onSubtitleExtAdded: $trackIndex-$url-$playerId');
            }));
    aliPlayer.setOnSubtitleHide((trackIndex, subtitleID, playerId) =>
        _checkPlayerIdAndCall(playerId, () {
          debugPrint(
              'aliPlayerController onSubtitleHide: $trackIndex-$subtitleID-$playerId');
        }));
    aliPlayer.setOnSubtitleShow((trackIndex, subtitleID, subtitle, playerId) =>
        _checkPlayerIdAndCall(playerId, () {
          debugPrint(
              'aliPlayerController onSubtitleShow: $trackIndex-$subtitleID-$subtitle-$playerId');
        }));
  }

  void _connectivityFunc(ConnectivityResult result) {
    connected = result;
    final _noneNetwork = connected == ConnectivityResult.none;
    final _mobileNetwork = connected == ConnectivityResult.mobile;
    if (_noneNetwork) {
      _setError(_AliPlayerErrorType.noneNetwork);
    } else if (_hasError && _errorType == _AliPlayerErrorType.noneNetwork) {
      _clearError();
    }
    if (!_noneNetwork && !_isPrepared && !_isPlaying) {
      prepare();
    }
    if (_mobileNetwork && shouldCheckAllowMobileNetwork) {
      pause();
    }
    notifyListeners();
  }

  /// 设置网络监听
  Future<void> _setConnectivity() async {
    if (_connectivitySubscription == null) {
      await Connectivity().checkConnectivity().then(_connectivityFunc);
      _connectivitySubscription =
          Connectivity().onConnectivityChanged.listen(_connectivityFunc);
    }
  }

  void _setError(_AliPlayerErrorType type) {
    if (!_hasError || type != _errorType) {
      _hasError = true;
      _errorType = type;
      notifyListeners();
    }
  }

  void _clearError() {
    if (_hasError || _errorType != null) {
      _hasError = false;
      _errorType = null;
      notifyListeners();
    }
  }

  void _setPrepared() {
    if (!_isPrepared) {
      _isPrepared = true;
      notifyListeners();
    }
  }

  Future<void> _getMediaInfo() async {
    try {
      final dynamic _info = await aliPlayer.getMediaInfo();
      debugPrint('aliPlayerController getMediaInfo: $_info');
      if (_info != null) {
        mediaInfo =
            AVPMediaInfo.fromJson((_info as Map).cast<String, dynamic>());
        bool _shouldUpdate = false;
        if (mediaInfo!.duration != null) {
          _duration = Duration(milliseconds: mediaInfo!.duration!);
          _shouldUpdate = true;
        }
        if (mediaInfo!.tracks != null && mediaInfo!.tracks!.isNotEmpty) {
          final _track = mediaInfo!.tracks!.firstWhereOrNull((e) =>
              e.trackIndex != null &&
              e.videoWidth != null &&
              e.videoHeight != null &&
              e.videoWidth! > 0 &&
              e.videoHeight! > 0);
          if (_track != null) {
            currentTrackInfo = _track;
            aliPlayer.selectTrack(_track.trackIndex!, accurate: 1);
          }
          _shouldUpdate = true;
        }
        if (_shouldUpdate) {
          notifyListeners();
        }
      }
    } catch (error, stackTrace) {
      Logger().warn('AliPlayerController getMediaInfo error:',
          error: error, stackTrace: stackTrace);
    }
  }

  /// 初始化配置
  Future<void> initialize(int id) async {
    await _setConnectivity();
    await setView(id);
    if (_isInitialized || _isPrepared) {
      return;
    }
    if (fullScreenByDefault) {
      enterFullScreen();
    }
    _viewId = id;
    // 开启缓存
    try {
      String _cachePath = '';
      final _temporaryDirectory = await getApplicationSupportDirectory();
      if (await _temporaryDirectory.exists()) {
        if (Platform.isAndroid) {
          _cachePath = '${_temporaryDirectory.path}/cache/';
          final _cachePathDirectory = Directory(_cachePath);
          if (!(await _cachePathDirectory.exists())) {
            await _cachePathDirectory.create();
          }
        } else if (Platform.isIOS) {
          _cachePath = 'cache';
        }
        final _cacheConfig = <String, dynamic>{
          // 是否开启缓存功能
          'mEnable': true,
          // 缓存目录
          'mDir': _cachePath,
          // 缓存目录的最大占用空间
          'mMaxSizeMB': '200',
          // 设置能够缓存的单个文件的最大时长
          'mMaxDurationS': '100',
          // 起播缓冲区时长
          'mStartBufferDuration': '500',
          // 高缓冲时长
          'mHighBufferDuration': '3000',
          // 最大缓冲区时长
          'mMaxBufferDuration': '50000',
          // 最大延迟。注意：直播有效
          'mMaxDelayTime': '5000',
          // 网络超时时间
          'mNetworkTimeout': '5000',
          // 网络重试次数
          'mNetworkRetryCount': '2',
          // 最大probe大小
          // 'mMaxProbeSize': _mMaxProbeSizeController.text,
          // // referrer
          // 'mReferrer': _mReferrerController.text,
          // // http代理
          // 'mHttpProxy': _mHttpProxyController.text,
          // // 是否启用SEI
          // 'mEnableSEI': mEnableSEI,
          // // 停止后是否清空画面
          // 'mClearFrameWhenStop': !mShowFrameWhenStop,
          // // 禁用Video
          // 'mDisableVideo': mDisableVideo,
          // // 禁用Audio
          // 'mDisableAudio': mDisableAudio
        };
        aliPlayer.setCacheConfig(_cacheConfig);
      }
    } catch (error, stackTrace) {
      Logger().warn('AliPlayerController initialize error:',
          error: error, stackTrace: stackTrace);
    }
    await prepare();
    _isInitialized = true;
    notifyListeners();
  }

  /// 准备
  Future<void> prepare() async {
    if (!networkAvailable || shouldCheckAllowMobileNetwork) {
      return;
    }
    try {
      if (aliPlayer is! FlutterAliListPlayer) {
        // 设置播放链接
        await aliPlayer.setUrl(url);
      }
      // 设置自动播放
      if (autoPlay &&
          (connected == ConnectivityResult.wifi ||
              (connected == ConnectivityResult.mobile && allowMobileNetwork))) {
        await aliPlayer.setAutoPlay(autoPlay);
      }
      // 设置循环播放
      await aliPlayer.setLoop(looping);
      // 准备播放
      await aliPlayer.prepare();
      // 获取信息
      await _getMediaInfo();
      if (startAt != null) {
        await seekTo(startAt!, seekTo: true);
      }
      _setPrepared();
    } catch (error, stackTrace) {
      Logger().warn('AliPlayerController prepare error:',
          error: error, stackTrace: stackTrace);
    }
  }

  /// 设置视图id
  Future<void> setView(int id) async {
    try {
      await aliPlayer.setPlayerView(id);
    } catch (error, stackTrace) {
      Logger().warn('AliPlayerController setView error:',
          error: error, stackTrace: stackTrace);
    }
  }

  /// 重置视图id
  Future<void> resetView() async {
    if (_viewId != null) {
      await setView(_viewId!);
    }
  }

  /// 开启全屏
  void enterFullScreen() {
    _isFullScreen = true;
    notifyListeners();
  }

  /// 退出全屏
  void exitFullScreen() {
    _isFullScreen = false;
    notifyListeners();
  }

  /// 切换全屏
  void toggleFullScreen() {
    _isFullScreen = !_isFullScreen;
    notifyListeners();
  }

  /// 切换暂停/播放
  void togglePause() {
    _isPlaying ? pause() : play();
  }

  /// 播放
  Future<void> play() async {
    if (_isPlayCompleted) {
      _isReloading = true;
      notifyListeners();
      await stop();
      await prepare();
      _isPlayCompleted = false;
      _isReloading = false;
    }
    _isPlaying = true;
    notifyListeners();
    await aliPlayer.play();
  }

  /// 暂停
  Future<void> pause() async {
    _isPlaying = false;
    notifyListeners();
    await aliPlayer.pause();
  }

  /// 停止
  Future<void> stop() async {
    _isPlaying = false;
    _isPlayCompleted = true;
    _isSeekCompleted = true;
    _isBuffering = false;
    _isReloading = false;
    notifyListeners();
    await aliPlayer.stop();
  }

  /// 销毁
  Future<void> destroy() async {
    _isPlaying = false;
    _isPlayCompleted = true;
    _isSeekCompleted = true;
    _isBuffering = false;
    _isReloading = false;
    notifyListeners();
    await aliPlayer.destroy();
  }

  /// 跳转进度
  Future<void> seekTo(Duration to, {bool seekTo = false}) async {
    _position = to;
    notifyListeners();
    if (seekTo) {
      _isSeekCompleted = false;
      await aliPlayer.seekTo(to.inMilliseconds, FlutterAvpdef.ACCURATE);
    }
  }

  /// 允许移动网络播放
  Future<void> allowMobileNetworkAndPlay() async {
    _allowMobileNetwork = true;
    notifyListeners();
    if (!_isPrepared) {
      await reload();
    } else {
      await play();
    }
  }

  /// 设置url链接
  Future<void> setUrl(String value) async {
    if (value.isEmpty || value == url) {
      return;
    }
    url = value;
    await reload();
  }

  /// 重新加载
  Future<void> reload() async {
    if (!networkAvailable || shouldCheckAllowMobileNetwork || isReloading) {
      return;
    }
    _isReloading = true;
    notifyListeners();
    _clearError();
    await stop();
    await prepare();
    await play();
    _isReloading = false;
    notifyListeners();
  }

  /// 显示控制窗
  void setShowControls({required bool value}) {
    if (_showControls != value) {
      _showControls = value;
      notifyListeners();
    }
  }

  @override
  void notifyListeners() {
    if (_mount) {
      super.notifyListeners();
    }
  }

  @override
  void dispose() {
    _mount = false;
    _connectivitySubscription?.cancel();
    _connectivitySubscription = null;
    pause();
    stop();
    destroy();
    super.dispose();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is AliPlayerController && other.playerId == playerId;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[playerId];
    return hashList(values);
  }
}
