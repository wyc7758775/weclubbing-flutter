// part of 'tx_lite_av_sdk.dart';
//
// ///
// typedef OnProgress = void Function(double progress, double duration);
//
// ///
// class TxLiteAvSdkVodPlayer extends StatefulWidget {
//   ///
//   TxLiteAvSdkVodPlayer({
//     Key? key,
//     this.onCreated,
//     this.onProgress,
//   }) : super(key: key);
//
//   ///
//   final OnViewCreated? onCreated;
//
//   ///
//   final OnProgress? onProgress;
//
//   ///
//   late MethodChannel _methodChannel;
//
//   ///
//   late EventChannel _eventChannel;
//
//   ///
//   late StreamSubscription _streamSubscription;
//
//   @override
//   State<StatefulWidget> createState() {
//     return _TxLiteAvSdkVodPlayerState();
//   }
//
//   /// 启动从指定 URL 播放 RTMP 音视频流
//   Future<int?> startPlay(String url) async {
//     return _methodChannel.invokeMethod<int>('startPlay', {
//       "url": url,
//     });
//   }
//
//   /// 停止播放音视频流。
//   Future<void> stopPlay() async {
//     return _methodChannel.invokeMethod('stopPlay');
//   }
//
//   /// 是否正在播放。
//   ///
//   /// YES 拉流中，NO 没有拉流。
//   Future<bool?> isPlaying() async {
//     return _methodChannel.invokeMethod<bool>('isPlaying');
//   }
//
//   /// 暂停播放
//   Future<void> pause() async {
//     return _methodChannel.invokeMethod('pause');
//   }
//
//   /// 继续播放
//   Future<void> resume() async {
//     return _methodChannel.invokeMethod('resume');
//   }
//
//   /// 设置画面的方向
//   Future<void> setRenderRotation(int rotation) async {
//     return _methodChannel
//         .invokeMethod('setRenderRotation', {"rotation": rotation});
//   }
//
//   /// 设置画面的裁剪模式。
//   Future<void> setRenderMode(TX_LITE_AV_SDK_RENDER_MODE mode) async {
//     return _methodChannel.invokeMethod('setRenderMode', {"mode": mode});
//   }
//
//   /// 截图
//   // Future<void>snapshot() async {}
//
//   /// 设置静音
//   Future<void> setMute(bool bEnable) async {
//     return _methodChannel.invokeMethod('setMute', {"bEnable": bEnable});
//   }
//
//   /// 设置音量
//   Future<void> setVolume(int volume) async {
//     return _methodChannel.invokeMethod('setVolume', {"volume": volume});
//   }
//
//   /// 设置声音模式
//   // Future<void> setAudioRoute(int audioRoute) async {
//   //   return  _channel
//   //       .invokeMethod('setAudioRoute', {"audioRoute": audioRoute});
//   // }
//
//   /// 设置状态浮层 view 在渲染 view 上的边距
//   Future<void> setLogViewMargin(int margin) async {
//     return _methodChannel.invokeMethod("setLogViewMargin", {"margin": margin});
//   }
//
//   /// 是否显示播放状态统计及事件消息浮层 view
//   Future<void> showVideoDebugLog(bool isShow) async {
//     return _methodChannel.invokeMethod("showVideoDebugLog", {"isShow": isShow});
//   }
//
//   ///
//   Future<void> seek(double progress) async {
//     return _methodChannel.invokeMethod("seek", {"progress": progress});
//   }
// }
//
// class _TxLiteAvSdkVodPlayerState extends State<TxLiteAvSdkVodPlayer> {
//   @override
//   void dispose() {
//     widget._streamSubscription.cancel();
//     super.dispose();
//   }
//
//   @override
//   // ignore: missing_return
//   Widget build(BuildContext context) {
//     if (Platform.isIOS) {
//       return UiKitView(
//         viewType: 'tx_lite_av_sdk_vod_player',
//         creationParams: <String, dynamic>{},
//         creationParamsCodec: const StandardMessageCodec(),
//         onPlatformViewCreated: (int id) {
//           widget._methodChannel =
//               MethodChannel('tx_lite_av_sdk_vod_player_$id');
//           widget._eventChannel =
//               EventChannel("com.weclubbing.tx_lite_av_sdk_vod_player_event");
//           // widget._streamSubscription =
//           //     widget._eventChannel.receiveBroadcastStream().listen((event) {
//           //   if (widget.onProgress != null) {
//           //     widget.onProgress(event["progress"], event["duration"]);
//           //   }
//           // });
//         },
//       );
//     } else if (Platform.isAndroid) {
//       return AndroidView(
//         viewType: 'tx_lite_av_sdk_vod_player',
//         creationParams: <String, dynamic>{},
//         creationParamsCodec: const StandardMessageCodec(),
//         onPlatformViewCreated: (int id) {
//           widget._methodChannel =
//               MethodChannel('tx_lite_av_sdk_vod_player_$id');
//           widget._eventChannel =
//               EventChannel("com.weclubbing.tx_lite_av_sdk_vod_player_event");
//           // widget._streamSubscription =
//           //     widget._eventChannel.receiveBroadcastStream().listen((event) {
//           //   if (widget.onProgress != null) {
//           //     widget.onProgress(event["progress"], event["duration"]);
//           //   }
//           // });
//           if (widget.onCreated != null) {
//             widget.onCreated!(id);
//           }
//         },
//       );
//     } else {
//       return Text("Only supports Android and IOS");
//     }
//   }
// }
