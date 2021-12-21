import 'package:flutter_plugin_record/flutter_plugin_record.dart';

/// 控制器
class MusicController {
  /// 音频录制
  static FlutterPluginRecord? recordPlugin;

  ///
  static String? bgmUrl;

  /// 初始化
  static void init() {
    // if (recordPlugin == null) {
    //   recordPlugin = FlutterPluginRecord();
    //
    //   recordPlugin!.initRecordMp3();
    //
    //   recordPlugin!.responsePlayStateController.listen((data) {
    //     if (data.playState == "complete") {
    //       recordPlugin!.playByPath(
    //         bgmUrl!,
    //         "url",
    //       );
    //     }
    //   });
    // }
  }

  /// 停止
  static void stop() async {
    // recordPlugin?.stopPlay();
  }

  /// 暂停/播放
  static void togglePause() async {}

  /// 暂停
  static void pause() async {
    // if (recordPlugin != null) {
    //   recordPlugin!.pausePlay();
    // }
  }

  /// 播放
  static void play({required String url}) async {
    // init();
    //
    // bgmUrl = url;
    //
    // Future.delayed(const Duration(seconds: 1), () {
    //   recordPlugin!.playByPath(
    //     bgmUrl!,
    //     "url",
    //   );
    // });
  }

  /// 销毁
  static void dispose() {
    // recordPlugin?.stopPlay();
    // recordPlugin?.dispose();
  }
}
