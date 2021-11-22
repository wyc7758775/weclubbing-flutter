import 'dart:async';
import 'dart:io';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/utils/mixin.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// 长连接控制器(tcp)
class WBSocketController extends GetxController with WBSocketUtilMixin {
  /// 构造
  WBSocketController();

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 连接超时时间，5s
  final _timeoutDuration = const Duration(seconds: 5);

  /// 心跳间隔时间，10s一次
  final _pingInterval = const Duration(seconds: 10);

  /// 重连间隔时间 5s
  final _reconnectDuration = const Duration(seconds: 5);

  /// 连接实例
  Socket? _socket;

  /// 是否需要重新连接
  bool _shouldReconnectSocket = false;

  /// 是否重连中
  bool _isReconnectingSocket = false;

  /// 是否已开启连接
  bool get _hasSocket => _socket != null;

  /// 是否有权限
  bool get _hasAuth =>
      _signController.isSignIn && _signController.userId != null;

  /// 是否已开启连接且有权限
  bool get _hasSocketAndAuth => _hasSocket && _hasAuth;

  /// 是否开启日志
  bool get _enableLog => true;

  /// ping 任务定时器
  Timer? _timer;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 销毁
  @override
  void onClose() {
    super.onClose();
    disconnectSocket();
  }

  /// 初始化
  Future<void> init() async {
    _signInListener();
    _signController.signInNotifier.addListener(_signInListener);
  }

  /// 登录监听
  void _signInListener() {
    final _isSignIn = _signController.signInNotifier.value;
    if (_isSignIn) {
      _shouldReconnectSocket = true;
      connectSocket();
    } else {
      _shouldReconnectSocket = false;
      disconnectSocket();
    }
  }

  /// 开启心跳任务
  Future<void> startPingTask() async {
    stopPingTask();
    _timer = Timer.periodic(_pingInterval, (_) {
      ping();
    });
  }

  /// 停止心跳任务
  Future<void> stopPingTask() async {
    _timer?.cancel();
    _timer = null;
  }

  /// 连接
  Future<void> connectSocket() async {
    if (!_hasSocket && _hasAuth) {
      _debugPrint('connect socket');
      try {
        _socket = await Socket.connect(
          socketConnectUrl,
          socketConnectPort,
          timeout: _timeoutDuration,
        );
        _socket!.listen(
          _handleSocketEvent,
          onError: _handleSocketError,
          onDone: _handleSocketDone,
        );
        register();
        startPingTask();
        return;
      } catch (error, stackTrace) {
        Logger().error(
          'connect socket error',
          error: error,
          stackTrace: stackTrace,
        );
        _handleSocketError(error, stackTrace);
      }
    }
  }

  /// 处理远端数据
  void _handleSocketEvent(dynamic message) {
    _debugPrint('socket listen: $message');
    if (message != null && message is List<int> && message.isNotEmpty) {
      // 是否心跳返回
      if (isPing(message)) {
        _debugPrint('socket ping done: ${parseData(message)}');
      }
      // 是否推送返回
      if (isPush(message)) {
        _debugPrint('socket push done: ${parseData(message)}');
      }
      // 是否注册返回
      if (isRegister(message)) {
        _debugPrint('socket register done: ${parseData(message)}');
      }
    }
  }

  /// 出错重连
  void _handleSocketError(Object error, StackTrace stackTrace) {
    Logger().error(
      'socket error, prepare reconnect',
      error: error,
      stackTrace: stackTrace,
    );
    reconnectSocket();
  }

  /// 结束重连
  void _handleSocketDone() {
    _debugPrint('socket done, prepare reconnect');
    reconnectSocket();
  }

  /// 重连
  Future<void> reconnectSocket() async {
    if (_shouldReconnectSocket && !_isReconnectingSocket) {
      disconnectSocket();
      _isReconnectingSocket = true;
      Future<void>.delayed(_reconnectDuration).then((_) async {
        _debugPrint('socket reconnect');
        await connectSocket();
        _isReconnectingSocket = false;
      });
    }
  }

  /// 断开
  Future<void> disconnectSocket() async {
    if (_hasSocket) {
      _debugPrint('socket disconnect');
      _socket!.close();
      _socket = null;
      stopPingTask();
    }
  }

  /// 心跳
  Future<bool> ping() async {
    if (_hasSocketAndAuth) {
      _debugPrint('socket ping');
      try {
        _socket!.add(pingBytes);
        return true;
      } catch (error, stackTrace) {
        Logger().error(
          'register socket error',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return false;
  }

  /// 推送
  Future<bool> push(Map<String, dynamic> data) async {
    if (_hasSocketAndAuth) {
      _debugPrint('socket push: $data');
      try {
        final _bytes = packageData(pushCode, data: data);
        if (_bytes != null) {
          _socket!.add(_bytes);
          return true;
        }
      } catch (error, stackTrace) {
        Logger().error(
          'register socket error',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return false;
  }

  /// 注册
  Future<bool> register() async {
    if (_hasSocketAndAuth) {
      final _data = <String, dynamic>{
        "ver": "1.1",
        "platform": Platform.operatingSystem.toLowerCase(),
        "userId": _signController.userId
      };
      _debugPrint('socket register: $_data');
      try {
        final _bytes = packageData(registerCode, data: _data);
        if (_bytes != null) {
          _socket!.add(_bytes);
          return true;
        }
      } catch (error, stackTrace) {
        Logger().error(
          'register socket error',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return false;
  }

  /// 打印
  void _debugPrint(String p) {
    if (_enableLog) {
      debugPrint(p);
    }
  }
}
