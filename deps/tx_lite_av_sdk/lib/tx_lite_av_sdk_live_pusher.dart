part of 'tx_lite_av_sdk.dart';

/// 推流
class TxLiteAvSdkLivePusher extends StatefulWidget {
  /// 构造
  TxLiteAvSdkLivePusher({
    Key? key,
    this.controller,
    this.listener,
    this.onViewCreated,
  }) : super(key: key);

  /// 控制器
  final TxLiteAvSdkLivePusherController? controller;

  /// 监听器
  final TxLiteAvSdkListener? listener;

  /// 视图创建完成回调
  final OnViewCreated? onViewCreated;

  @override
  State<StatefulWidget> createState() {
    return _TxLiteAvSdkLivePusherState();
  }
}

class _TxLiteAvSdkLivePusherState extends State<TxLiteAvSdkLivePusher> {
  late MethodChannel _channel;

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return UiKitView(
        viewType: 'tx_lite_av_sdk_live_pusher',
        creationParams: <String, dynamic>{},
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: _handleViewCreated,
      );
    } else if (Platform.isAndroid) {
      return AndroidView(
        viewType: 'tx_lite_av_sdk_live_pusher',
        creationParams: <String, dynamic>{},
        creationParamsCodec: const StandardMessageCodec(),
        onPlatformViewCreated: _handleViewCreated,
      );
    } else {
      return Text("Only supports Android and IOS");
    }
  }

  /// 视图创建完成回调
  void _handleViewCreated(int id) {
    _channel = MethodChannel('tx_lite_av_sdk_live_pusher_$id');
    widget.controller?.channel = _channel;
    widget.listener?.channel = _channel;
    if (widget.onViewCreated != null) {
      widget.onViewCreated!(id);
    }
    print('channel id: ${_channel.name}');
  }
}
