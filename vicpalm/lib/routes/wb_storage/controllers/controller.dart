import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/constants/urls.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/io.dart' as wsc;
import 'package:web_socket_channel/status.dart' as status;
import 'package:weclubbing_helper/weclubbing_helper.dart' as helper;

const _ping = 1;
const _push = 2;
const _register = 3;

final _pingBytes = Uint8List.fromList([0, 4, 0, 0, 0, _ping]);

/// 是否 ping
bool _isPing(List<int> bytes) {
  return bytes.length == _pingBytes.length &&
      bytes.join('') == _pingBytes.join('');
}

/// 是否注册
bool _isPush(List<int> bytes) {
  return bytes.length > 5 && bytes[6] == _push;
}

/// 是否注册
bool _isRegister(List<int> bytes) {
  return bytes.length > 5 && bytes[6] == _register;
}

/// 控制器
class WBStorageController extends GetxController {
  /// 初始化
  WBStorageController();

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// ping心跳间隔时间，10s ping一次
  final _pingInterval = const Duration(seconds: 10);

  /// 重连间隔时间 3s
  final _reconnectDuration =
      kReleaseMode ? const Duration(seconds: 5) : const Duration(seconds: 10);

  /// 实例 socket
  wsc.IOWebSocketChannel? _socket;

  /// 是否需要重新连接
  bool _shouldReconnectSocket = false;

  /// 是否重连中
  bool _isReconnectingSocket = false;

  bool get _hasSocket => _socket != null;

  bool get _hasAuth =>
      _signController.isSignIn && _signController.userId != null;

  bool get _hasSocketAndAuth => _hasSocket && _hasAuth;

  bool get _enableLog => true;

  /// ping 任务定时器
  Timer? _timer;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  @override
  void onClose() {
    super.onClose();
    disconnectSocket();
  }

  /// 初始化控制器
  Future<void> init() async {
    _signInListener();
    _signController.signInNotifier.addListener(_signInListener);
  }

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

  /// 开始 ping 任务
  Future<void> startPingTask() async {
    stopPingTask();
    _timer = Timer.periodic(_pingInterval, (_) {
      ping();
    });
  }

  /// 停止 ping 任务
  Future<void> stopPingTask() async {
    _timer?.cancel();
    _timer = null;
  }

  /// 连接 socket
  Future<void> connectSocket() async {
    if (!_hasSocket && _hasAuth) {
      _debugPrint('connect socket');
      try {
        final _ws = await WebSocket.connect(Urls.wsUrl);
        _ws.pingInterval = _pingInterval;
        _socket = wsc.IOWebSocketChannel(_ws);
        _socket!.stream.listen(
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
      }
      // TODO 失败重连
    }
  }

  void _handleSocketEvent(dynamic message) {
    _debugPrint('socket listen: $message');
    if (message != null && message is List<int> && message.isNotEmpty) {
      // 是否ping返回
      if (_isPing(message)) {
        _debugPrint('socket pong');
      }
      // 是否发送返回
      if (_isPush(message)) {
        _debugPrint('socket pushed done');
      }
      // 是否注册返回
      if (_isRegister(message)) {
        _debugPrint('socket register done');
      }
    }
  }

  void _handleSocketError(Object error, StackTrace stackTrace) {
    Logger().error(
      'socket error, prepare reconnect',
      error: error,
      stackTrace: stackTrace,
    );
    reconnectSocket();
  }

  void _handleSocketDone() {
    _debugPrint('socket done, prepare reconnect');
    reconnectSocket();
  }

  /// 重连 socket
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

  /// 断开 socket
  Future<void> disconnectSocket() async {
    if (_hasSocket) {
      _debugPrint('socket disconnect');
      _socket!.sink.close(status.goingAway);
      _socket = null;
      stopPingTask();
    }
  }

  /// 心跳
  Future<bool> ping() async {
    if (_hasSocketAndAuth) {
      _debugPrint('socket ping');
      try {
        _socket!.sink.add(_pingBytes);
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

  /// 发送
  Future<bool> push(Map<String, dynamic> data) async {
    if (_hasSocketAndAuth) {
      _debugPrint('socket push: $data');
      try {
        final _bytes = _getBytesFromMap(data, _register);
        if (_bytes != null) {
          _socket!.sink.add(_bytes);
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
        final _bytes = _getBytesFromMap(_data, _register);
        if (_bytes != null) {
          _socket!.sink.add(_bytes);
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

  /// map 转 bytes
  List<int>? _getBytesFromMap(Map<String, dynamic> data, int type) {
    _debugPrint('socket getBytesFromMap: $data');
    try {
      final _json = json.encode(data);
      final _hex = helper.UtilHelper.stringToBytes(_json);
      _socket!.sink.add(
        Uint8List.fromList([0, _hex.length + 4, 0, 0, 0, type, ..._hex]),
      );
    } catch (error, stackTrace) {
      Logger().error(
        'socket getBytesFromMap error',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  void _debugPrint(String p) {
    if (_enableLog) {
      debugPrint(p);
    }
  }
}
