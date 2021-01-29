import 'package:connectivity/connectivity.dart';

/// 网络状态
class NetworkInfo {
  /// 初始化
  NetworkInfo();

  /// 网络状态
  Future<bool> get isConnected => Connectivity()
      .checkConnectivity()
      .then((ConnectivityResult value) => value != ConnectivityResult.none);
}
