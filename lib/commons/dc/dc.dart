import 'package:weclubbing/commons/logger/logger.dart';

/// 数据通道
class DC<Error, Data> {
  ///
  Error? error;

  ///
  Data? data;

  ///
  DC({
    this.error,
    this.data,
  });

  /// 是否出错
  bool get hasError => error != null;

  /// 是否包含数据
  bool get hasData => data != null;

  /// 返回错误
  factory DC.error(Error error) {
    Logger().debug('DC.error', error: error);
    return DC(
      error: error,
      data: null,
    );
  }

  /// 返回数据
  factory DC.data(Data data) {
    return DC(
      error: null,
      data: data,
    );
  }

  /// 提取
  factory DC.forward(DC _dc, Data data) {
    if (_dc.hasError) {
      return DC.error(_dc.error as Error);
    }
    return DC.data(data);
  }

  /// 提取
  void pick({
    Function(Error error)? onError,
    Function(Data data)? onData,
  }) {
    if (hasError) {
      if (onError != null && error != null) {
        onError(error!);
      }
      return;
    }

    if (hasData) {
      if (onData != null) {
        onData(data!);
      }
      return;
    }
  }
}
