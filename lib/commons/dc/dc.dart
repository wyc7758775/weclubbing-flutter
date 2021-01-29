import 'package:meta/meta.dart';

/// 数据通道
class DC<Error, Data> {
  ///
  Error error;

  ///
  Data data;

  ///
  DC({
    @required this.error,
    @required this.data,
  });

  /// 是否出错
  bool get hasError => error != null;

  /// 是否包含数据
  bool get hasData => data != null;

  /// 出错
  factory DC.error(Error error) {
    return DC(
      error: error,
      data: null,
    );
  }

  /// 正常
  factory DC.data(Data data) {
    return DC(
      error: null,
      data: data,
    );
  }

  ///
  factory DC.forward(DC _dc, Data data) {
    if (_dc.hasError) {
      return DC.error(_dc.error as Error);
    }

    return DC.data(data);
  }

  /// 提取
  /// onError, onNoError, onData or onNoData
  void pick({
    Function(Error error) onError,
    // Function(Data data) onNoError,
    Function(Data data) onData,
    // Function() onNoData,
  }) {
    if (hasError) {
      if (onError != null) {
        onError(error);
      }

      return;
    }

    // if (onNoError != null) {
    //   onNoError(data);
    //
    //   return;
    // }

    if (hasData) {
      if (onData != null) {
        onData(data);
      }

      return;
    }

    // if (onNoData != null) {
    //   onNoData();
    //
    //   return;
    // }
  }
}
