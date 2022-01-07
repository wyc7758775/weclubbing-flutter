import 'package:flutter/material.dart';

/// 图片序列帧动画组件
class ImageFrameAnimationWidget extends StatefulWidget {
  /// 构造
  const ImageFrameAnimationWidget({
    Key? key,
    required this.controller,
    required this.imageAssets,
    required this.width,
    required this.height,
    this.autoStart = true,
  }) : super(key: key);

  /// 控制器
  final AnimationController controller;

  /// 图片
  final List<String> imageAssets;

  /// 宽度
  final double width;

  /// 高度
  final double height;

  /// 是否自动开始
  final bool autoStart;

  @override
  State<StatefulWidget> createState() => _ImageFrameAnimationWidgetState();
}

class _ImageFrameAnimationWidgetState extends State<ImageFrameAnimationWidget>
    with SingleTickerProviderStateMixin {
  // 动画控制
  late Animation<double> _animation;

  AnimationController get _controller => widget.controller;

  @override
  void initState() {
    super.initState();
    final imageCount = widget.imageAssets.length;
    _controller.addStatusListener((AnimationStatus status) {
      if (status == AnimationStatus.completed) {
        _controller.forward(from: 0.0);
      }
    });
    _animation =
        Tween<double>(begin: 0, end: imageCount.toDouble()).animate(_controller)
          ..addListener(() {
            setState(() {});
          });
    if (widget.autoStart) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(ImageFrameAnimationWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.autoStart != widget.autoStart && widget.autoStart) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int ix = _animation.value.floor() % widget.imageAssets.length;
    // 把所有图片都加载进内容，否则每一帧加载时会卡顿
    List<Widget> images = [];
    for (int i = 0; i < widget.imageAssets.length; ++i) {
      if (i != ix) {
        images.add(
          Image.asset(
            widget.imageAssets[i],
            width: 0,
            height: 0,
          ),
        );
      }
    }
    images.add(
      Image.asset(
        widget.imageAssets[ix],
        width: widget.width,
        height: widget.height,
      ),
    );
    return Stack(alignment: AlignmentDirectional.center, children: images);
  }
}
