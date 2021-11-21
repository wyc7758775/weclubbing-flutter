/// 错误
class DCResult<Data> implements Exception {
  /// 构造
  const DCResult({
    this.success = false,
    this.code,
    this.message,
    this.data,
  });

  /// 是否成功
  final bool success;

  /// 错误代码
  final String? code;

  /// 错误信息
  final String? message;

  /// 数据
  final Data? data;

  /// 序列化为字符串
  @override
  String toString() {
    return "Exception: code($code) message($message) data($data)";
  }
}

/// 数据通道
class DC<Data> {
  /// 构造
  DC({this.result});

  /// 数据
  DCResult<Data>? result;

  /// 是否出错
  bool get success => result != null && result!.success;

  /// 是否包含数据
  bool get hasData => result != null && result!.data != null;

  /// 是否验证通过
  bool get isValid => success && hasData;

  /// 返回错误
  factory DC.error({String? code, String? message}) {
    return DC<Data>(
      result: DCResult<Data>(
        success: false,
        code: code,
        message: message,
      ),
    );
  }

  /// 返回数据
  factory DC.data({required Data data, String? code, String? message}) {
    return DC<Data>(
      result: DCResult<Data>(
        success: true,
        data: data,
        code: code,
        message: message,
      ),
    );
  }
}
