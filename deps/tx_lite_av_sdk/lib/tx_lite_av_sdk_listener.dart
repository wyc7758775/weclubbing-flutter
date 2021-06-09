part of 'tx_lite_av_sdk.dart';

///
typedef TxLiteAvSdkListenerCallback<P> = void Function(
  TxLiteAvSdkListenerType type,
  P? params,
);

//// 监听器对象
class TxLiteAvSdkListener {
  ///
  Set<TxLiteAvSdkListenerCallback> listeners = Set();

  ///
  TxLiteAvSdkListener();

  /// 原生数据通道
  late MethodChannel _channel;

  /// 原生数据通道
  MethodChannel get channel => _channel;

  /// 原生数据通道
  set channel(MethodChannel c) {
    _channel = c;
    _channel.setMethodCallHandler(
      (methodCall) async {
        // print(
        //     "method: ${methodCall.method}, arguments: ${methodCall.arguments}");
        final arguments =
            jsonDecode(methodCall.arguments as String) as Map<String, dynamic>?;
        if (arguments != null) {
          switch (methodCall.method) {
            case 'onListener':
              final typeStr = arguments['type'] as String?;
              dynamic params = arguments['params'];

              TxLiteAvSdkListenerType? type;

              for (var item in TxLiteAvSdkListenerType.values) {
                if (item
                        .toString()
                        .replaceFirst("TxLiteAvSdkListenerType.", "") ==
                    typeStr) {
                  type = item;
                  break;
                }
              }
              if (type == null) {
                throw MissingPluginException();
              }
              for (var item in listeners) {
                item(type, params);
              }
              break;
            default:
              throw MissingPluginException();
          }
        }
      },
    );
  }

  /// 添加事件监听
  void addListener(TxLiteAvSdkListenerCallback func) {
    listeners.add(func);
  }

  /// 移除事件监听
  void removeListener(TxLiteAvSdkListenerCallback func) {
    listeners.remove(func);
  }
}
