import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/constants/urls.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/status.dart' as status;

/// 控制器
class WBStorageController extends GetxController // with WBStorageService
{
  /// 初始化
  WBStorageController();

  /// 实例 socket
  IOWebSocketChannel? _socketChannel;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    // autoGetMerchantClerkListFromServer();
    connectSocket();
  }

  /// 连接 socket
  Future<void> connectSocket() async {
    if (_socketChannel == null) {
      _socketChannel = IOWebSocketChannel.connect(
        Uri.parse(Urls().wsUrl),
        // 10s ping一次
        pingInterval: const Duration(seconds: 10),
      );

      _socketChannel!.stream.listen(
        (dynamic message) {
          debugPrint('socket listen: $message');
          _socketChannel!.sink.add('received!');
          _socketChannel!.sink.close(status.goingAway);
        },
        onError: (Object error, StackTrace stackTrace) {
          Logger().error(
            'socket error',
            error: error,
            stackTrace: stackTrace,
          );
        },
        onDone: () {
          debugPrint('socket done, prepare reconnect.');
        },
      );
    }
  }

  /// 重连 socket
  Future<void> reconnectSocket() async {
    disconnectSocket();
    Future<void>.delayed(const Duration(seconds: 3)).then((_) {
      debugPrint('socket reconnect.');
      connectSocket();
    });
  }

  /// 断开 socket
  Future<void> disconnectSocket() async {
    if (_socketChannel != null) {
      debugPrint('socket disconnect.');
      _socketChannel!.sink.close(status.goingAway);
      _socketChannel = null;
    }
  }
}
