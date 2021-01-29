import 'package:meta/meta.dart';

/// 缓存异常
class CacheException implements Exception {}

/// 网络错误异常
class BadNetworkException implements Exception {}

/// 服务器异常
class InternalServerException implements Exception {}

/// 未登录认证异常
class UnauthenticatedException implements Exception {}

/// api 异常
class ApiErrorMessageException implements Exception {
  /// 错误消息
  final String errorMessage;

  /// 初始化
  ApiErrorMessageException({@required this.errorMessage});
}
