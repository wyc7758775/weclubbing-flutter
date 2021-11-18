import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as socket_io;
import 'package:weclubbing_helper/weclubbing_helper.dart' as helper;

const _ping = 1;
const _push = 2;
const _register = 3;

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
  socket_io.Socket? _socket;

  /// 是否需要重新连接
  bool _shouldReconnectSocket = false;

  /// 是否重连中
  bool _isReconnectingSocket = false;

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

  /// 连接 socket
  Future<void> connectSocket() async {
    if (_socket == null && _signController.isSignIn) {
      debugPrint('connect socket');
      _socket = socket_io.io(
          'http://test.vicpalm.com:9090',
          socket_io.OptionBuilder()
              .setTransports(['websocket'])
              .disableAutoConnect()
              // .setPath("/realtime")
              // .setAuth({'token': "$token"})
              // .setExtraHeaders({
              //   'authentication': token,
              //   'Connection': 'upgrade',
              //   'Upgrade': 'websocket'
              // })
              .build());
      _socket!.open();
      _socket!.onopen((dynamic _) {
        debugPrint('socket open');
        register();
      });
      _socket!.onConnect((dynamic _) {
        debugPrint('socket connect');
      });
      _socket!.onDisconnect((dynamic _) {
        debugPrint('socket disconnect');
      });
      _socket!.on(_register.toString(), (dynamic data) {
        debugPrint('socket event: $data');
      });
      _socket!.onError((dynamic data) {
        debugPrint('socket error: $data');
      });

      // _socket!.stream.listen(
      //   (dynamic message) {
      //     debugPrint('socket listen: $message');

      //     final _pingBuffer = Uint32List.fromList([0, 4, 0, 0, 0, 1]).buffer;
      //     debugPrint(
      //         'socket listen: $_pingBuffer len: ${_pingBuffer.lengthInBytes}');
      //     _socket!.sink.add(_pingBuffer);
      //   },
      //   onError: (Object error, StackTrace stackTrace) {
      //     Logger().error(
      //       'socket error, prepare reconnect',
      //       error: error,
      //       stackTrace: stackTrace,
      //     );
      //     reconnectSocket();
      //   },
      //   onDone: () {
      //     debugPrint('socket done, prepare reconnect');
      //     reconnectSocket();
      //   },
      // );
    }
  }

  /// 重连 socket
  Future<void> reconnectSocket() async {
    if (_shouldReconnectSocket && !_isReconnectingSocket) {
      // disconnectSocket();
      // _isReconnectingSocket = true;
      // Future<void>.delayed(_reconnectDuration).then((_) async {
      //   debugPrint('socket reconnect');
      //   await connectSocket();
      //   _isReconnectingSocket = false;
      // });
    }
  }

  /// 断开 socket
  Future<void> disconnectSocket() async {
    if (_socket != null) {
      // debugPrint('socket disconnect');
      // _socket!.sink.close(status.goingAway);
      // _socket = null;
    }
  }

  /// 注册
  Future<void> register() async {
    if (_socket != null &&
        _signController.isSignIn &&
        _signController.userId != null) {
      final _data = <String, dynamic>{
        "ver": "1.1",
        "platform": Platform.operatingSystem.toLowerCase(),
        "userId": _signController.userId
      };
      debugPrint('socket register: $_data');
      try {
        final _json = json.encode(_data);
        final _hex = helper.UtilHelper.stringToBytes(_json);
        _socket!.emit(
          _register.toString(),
          Uint8List.fromList([0, _hex.length, ..._hex]),
        );
      } catch (error, stackTrace) {
        Logger().error(
          'register socket error',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
  }
}
