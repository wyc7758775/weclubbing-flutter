import 'package:flutter/material.dart';

class LiveRedEnvelopeAnimation extends StatefulWidget {
  final double w;
  final double h;
  final ImagesAnimationEntry entry;
  final int durationSeconds;

  const LiveRedEnvelopeAnimation(
      {this.w: 80, this.h: 80, required this.entry, this.durationSeconds: 3});

  @override
  _InState createState() {
    return _InState();
  }
}

class _InState extends State<LiveRedEnvelopeAnimation>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<int> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: Duration(seconds: widget.durationSeconds))
      ..repeat();
    _animation =
        IntTween(begin: widget.entry.lowIndex, end: widget.entry.highIndex)
            .animate(_controller);
//widget.entry.lowIndex 表示从第几下标开始，如0；widget.entry.highIndex表示最大下标：如7
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      builder: (BuildContext context, Widget? child) {
        String frame = _animation.value.toString();
        String stringAniMated = widget.entry.basePath;
        return Image.asset(
          stringAniMated.replaceAll('%s', frame), //根据传进来的参数拼接路径
          gaplessPlayback: true, //避免图片闪烁
          width: widget.w,
          height: widget.h,
        );
      },
      animation: _animation,
    );
  }
}

class ImagesAnimationEntry {
  int lowIndex = 0;
  int highIndex = 0;
  String basePath;

  ImagesAnimationEntry(this.lowIndex, this.highIndex, this.basePath);
}
