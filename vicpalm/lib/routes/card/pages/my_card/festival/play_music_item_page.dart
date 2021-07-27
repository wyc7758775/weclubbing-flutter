import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/7/26 09:55
/// 说明: 音乐播放item
class PlayMusicItemPage extends StatefulWidget {
  /// 构造函数
  const PlayMusicItemPage({Key? key}) : super(key: key);

  @override
  _PlayMusicItemPageState createState() => _PlayMusicItemPageState();
}

class _PlayMusicItemPageState extends State<PlayMusicItemPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  bool isPlay = true;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
      onPress: () {
        if (isPlay) {
          _animationController.stop();
        } else {
          _animationController.forward();
        }
        isPlay = !isPlay;
      },
      child: RotationTransition(
        turns: _animationController
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) {
              _animationController.reset();
              _animationController.forward();
            }
          }),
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
    super.dispose();
  }
}
