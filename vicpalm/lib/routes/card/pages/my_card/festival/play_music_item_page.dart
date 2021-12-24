import 'package:flutter/material.dart';

/// create by 韦斌 on 2021/7/26 09:55
/// 说明: 音乐播放item
class PlayMusicItemPage extends StatefulWidget {
  /// 构造函数
  const PlayMusicItemPage({
    this.animating = true,
    Key? key,
  }) : super(key: key);

  /// 是否播放
  final bool animating;

  @override
  _PlayMusicItemPageState createState() => _PlayMusicItemPageState();
}

class _PlayMusicItemPageState extends State<PlayMusicItemPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );

    if (widget.animating) {
      _animationController.repeat();
    }
  }

  @override
  void didUpdateWidget(PlayMusicItemPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animating != oldWidget.animating) {
      if (widget.animating) {
        _animationController.repeat();
      } else {
        _animationController.stop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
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
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
