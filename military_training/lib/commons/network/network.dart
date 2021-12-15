import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:event_bus/event_bus.dart';

/// 网络状态改变事件
class NetworkChangedEvent {
  /// 构造
  NetworkChangedEvent({
    required this.result,
  });

  ///
  final ConnectivityResult result;
}

/// 网络状态
class Network {
  /// 单例
  factory Network() {
    _singleton ??= Network._();
    return _singleton!;
  }

  /// 单例
  static Network? _singleton;

  /// 构造
  Network._() {
    if (_isTest) {
      _connected = ConnectivityResult.mobile;
      return;
    }
    // 首次获取
    checkConnected().then(
      (result) => _connected = result,
    );
    // 监听
    Connectivity().onConnectivityChanged.listen(
      (ConnectivityResult result) {
        _connected = result;
        eventBus.fire(NetworkChangedEvent(result: result));
      },
    );
  }

  /// 事件总线
  EventBus eventBus = EventBus();

  /// 网络是否已连接
  static ConnectivityResult _connected = ConnectivityResult.none;

  /// 网络是否已连接
  bool get isConnected => _connected != ConnectivityResult.none;

  /// 检查网络状态
  Future<ConnectivityResult> checkConnected() async {
    if (_isTest) {
      return ConnectivityResult.mobile;
    }
    return Connectivity().checkConnectivity();
  }

  /// 检查网络状态
  Future<bool> checkIsConnected() async {
    return (await checkConnected()) != ConnectivityResult.none;
  }

  /// 是否测试环境
  bool get _isTest {
    return Platform.environment.containsKey('FLUTTER_TEST');
  }
}
