/// 错误
class DCResult<Data> implements Exception {
  /// 构造
  const DCResult({this.errorCode, this.errorMessage, this.data});

  /// 错误代码
  final String? errorCode;

  /// 错误信息
  final String? errorMessage;

  /// 数据
  final Data? data;

  /// 序列化为字符串
  @override
  String toString() {
    return "Exception: code($errorCode) message($errorMessage) data($data)";
  }
}

/// 数据通道
class DC<Data> {
  /// 构造
  DC({this.result});

  /// 数据
  DCResult<Data>? result;

  /// 是否出错
  bool get hasError =>
      result != null &&
      (result!.errorCode != null || result!.errorMessage != null);

  /// 是否包含数据
  bool get hasData => result != null && result!.data != null;

  /// 是否验证通过
  bool get isValid => !hasError && hasData;

  /// 返回错误
  factory DC.error({String? errorCode, String? errorMessage}) {
    return DC<Data>(
      result: DCResult<Data>(
        errorCode: errorCode,
        errorMessage: errorMessage,
      ),
    );
  }

  /// 返回数据
  factory DC.data(Data data) {
    return DC<Data>(result: DCResult<Data>(data: data));
  }
}
