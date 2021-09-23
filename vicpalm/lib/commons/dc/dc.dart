/// 数据通道
class DC<Error, Data> {
  /// 构造
  DC({this.error, this.data});

  /// 错误
  Error? error;

  /// 数据
  Data? data;

  /// 是否出错
  bool get hasError => error != null;

  /// 是否包含数据
  bool get hasData => data != null;

  /// 返回错误
  factory DC.error(Error error) {
    return DC<Error, Data>(
      error: error,
    );
  }

  /// 返回数据
  factory DC.data(Data data) {
    return DC<Error, Data>(
      data: data,
    );
  }

  /// 向前返回（错误，数据）
  factory DC.forward(DC<Error, Data> _dc, Data data) {
    // 出错返回
    if (_dc.hasError) {
      return DC.error(_dc.error as Error);
    }
    // 返回
    return DC.data(data);
  }

  /// 提取
  Future<Data?> pickAsync() async {
    // 出错返回
    if (hasError) {
      throw error!;
    }
    // 返回
    if (hasData) {
      return data!;
    }
  }

  /// 提取
  void pick({
    Function(Error error)? onError,
    Function(Data data)? onData,
  }) {
    // 出错返回
    if (hasError) {
      if (onError != null && error != null) {
        onError(error as Error);
      }
      return;
    }
    // 返回
    if (hasData) {
      if (onData != null) {
        onData(data as Data);
      }
      return;
    }
  }
}
