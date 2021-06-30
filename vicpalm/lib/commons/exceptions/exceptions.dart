/// 缓存异常
class CacheErrorException implements Exception {
  /// 构造
  CacheErrorException({
    required this.message,
  });

  /// 错误消息
  final String message;

  @override
  String toString() => message;
}

/// 网络异常
class RequestBadNetworkErrorException implements Exception {
  /// 构造
  RequestBadNetworkErrorException({
    required this.message,
  });

  /// 错误消息
  final String message;

  @override
  String toString() => message;
}

/// 服务器异常
class ResponseInternalServerErrorException implements Exception {
  /// 构造
  ResponseInternalServerErrorException({
    required this.message,
  });

  /// 错误消息
  final String message;

  @override
  String toString() => message;
}

/// 未登录认证异常
class ResponseUnauthorizedErrorException implements Exception {
  /// 构造
  ResponseUnauthorizedErrorException({
    required this.message,
  });

  /// 错误消息
  final String message;

  @override
  String toString() => message;
}

/// 返回数据异常
class ResponseDataErrorException implements Exception {
  /// 构造
  ResponseDataErrorException({
    required this.message,
  });

  /// 错误消息
  final String message;

  @override
  String toString() => message;
}

/// 返回数据异常
class UnknownErrorException implements Exception {
  /// 构造
  UnknownErrorException({
    required this.message,
  });

  /// 错误消息
  final String message;

  @override
  String toString() => message;
}
