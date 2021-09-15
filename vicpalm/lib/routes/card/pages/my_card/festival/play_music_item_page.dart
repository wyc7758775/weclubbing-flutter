import 'package:flutter/material.dart';
import 'package:flutter_plugin_record/flutter_plugin_record.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/7/26 09:55
/// 说明: 音乐播放item
class PlayMusicItemPage extends StatefulWidget {
  /// 构造函数
  PlayMusicItemPage({
    required this.url,
    this.isPlays = true,
    this.callBack,
    Key? key,
  }) : super(key: key);

  /// 音频url
  final String url;

  /// 是否播放
  final bool isPlays;

  /// 回调函数
  Function(bool value)? callBack;

  @override
  _PlayMusicItemPageState createState() => _PlayMusicItemPageState();
}

class _PlayMusicItemPageState extends State<PlayMusicItemPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  /// 是否播放
  late bool isPlay;

  /// 音频录制
  FlutterPluginRecord recordPlugin = FlutterPluginRecord();

  @override
  void initState() {
    super.initState();

    isPlay = widget.isPlays;

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    _animationController.repeat();

    recordPlugin.initRecordMp3();

    recordPlugin.responsePlayStateController.listen((data) {
      print("播放路径   " + data.playPath);
      print("播放状态   " + data.playState);
      if (data.playState == 'complete') {
        // _businessPartController.isPlay = false;
        // globalKey.currentState!.handlePress();
      }
    });
    recordPlugin.playByPath(
      widget.url,
      "url",
    );
  }

  @override
  void didUpdateWidget(PlayMusicItemPage oldWidget) {
    if (oldWidget.isPlays != oldWidget) {
      recordPlugin.pausePlay();
      isPlay = widget.isPlays;
    }
  }

  @override
  Widget build(BuildContext context) {
    print('print 20:08: ${isPlay}');
    // if (_animationController.status == AnimationStatus.forward) {
    //   recordPlugin.playByPath(
    //     widget.url,
    //     "url",
    //   );
    // }

    return DSTouchable(
      onPress: () {
        if (isPlay) {
          _animationController.stop();
        } else {
          _animationController.repeat();
        }
        recordPlugin.pausePlay();
        isPlay = !isPlay;
        if (widget.callBack != null) {
          widget.callBack!(isPlay);
        }
      },
      child: RotationTransition(
        // turns: _animationController
        //   ..addStatusListener((status) {
        //     if (status == AnimationStatus.completed) {
        //       _animationController.reset();
        //       _animationController.forward();
        //     }
        //   }),
        turns: _animationController,
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.white,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(100),
            color: Colors.deepOrangeAccent,
          ),
          child: const Icon(
            Icons.music_note,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    recordPlugin.stopPlay();
    recordPlugin.dispose();
    super.dispose();
  }
}
