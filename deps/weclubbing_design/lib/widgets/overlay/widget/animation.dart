// ignore_for_file: non_constant_identifier_names
part of 'widget.dart';

/// 淡入淡出动画
Widget DSOverlayFadeAnimation(
  AnimationController controller,
  DSOverlayFutureFunc cancelFunc,
  Widget child,
) =>
    _DSOverlayFadeAnimation(
      controller: controller,
      child: child,
    );

/// 向下滑入向上滑出动画
Widget DSOverlaySlideDownUpAnimation(
  AnimationController controller,
  DSOverlayFutureFunc cancelFunc,
  Widget child,
) =>
    _DSOverlaySlideAnimation(
      controller: controller,
      reverse: true,
      child: child,
    );

/// 向上滑入向下滑出动画
Widget DSOverlaySlideUpDownAnimation(
  AnimationController controller,
  DSOverlayFutureFunc cancelFunc,
  Widget child,
) =>
    _DSOverlaySlideAnimation(
      controller: controller,
      child: child,
    );

/// 缩放动画
Widget DSOverlayZoomInOutAnimation(
  AnimationController controller,
  DSOverlayFutureFunc cancelFunc,
  Widget child,
) =>
    _DSOverlayZoomAnimation(
      controller: controller,
      child: child,
    );

/// 反向缩放动画
Widget DSOverlayZoomOutInAnimation(
  AnimationController controller,
  DSOverlayFutureFunc cancelFunc,
  Widget child,
) =>
    _DSOverlayZoomAnimation(
      controller: controller,
      reverse: true,
      child: child,
    );

/// 缩放动画
class _DSOverlayZoomAnimation extends StatefulWidget {
  /// 子部件
  final Widget child;

  /// 反转
  final bool reverse;

  /// 动画控制器
  final AnimationController controller;

  /// 构造
  const _DSOverlayZoomAnimation({
    Key? key,
    required this.controller,
    this.reverse = false,
    required this.child,
  }) : super(key: key);

  @override
  _DSOverlayZoomAnimationState createState() => _DSOverlayZoomAnimationState();
}

/// 缩放动画
class _DSOverlayZoomAnimationState extends State<_DSOverlayZoomAnimation>
    with SingleTickerProviderStateMixin {
  ///
  static final Tween<double> reverseTweenScale = Tween<double>(
    begin: 1.2,
    end: 1,
  );

  ///
  static final Tween<double> tweenScale = Tween<double>(
    begin: 0.8,
    end: 1,
  );

  ///
  static final Tween<double> tweenOpacity = Tween<double>(begin: 0, end: 1);

  ///
  late final Animation<double> animation;

  ///
  late final Animation<double> animationScale;

  ///
  late final Animation<double> animationOpacity;

  @override
  void initState() {
    animation =
        CurvedAnimation(parent: widget.controller, curve: Curves.decelerate);
    animationScale =
        (widget.reverse ? reverseTweenScale : tweenScale).animate(animation);
    animationOpacity = tweenOpacity.animate(animation);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (_, child) {
        return Transform.scale(
          scale: animationScale.value,
          child: Opacity(
            opacity: animationOpacity.value,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// 滑动动画
class _DSOverlaySlideAnimation extends StatefulWidget {
  /// 子部件
  final Widget child;

  /// 反转
  final bool reverse;

  /// 动画控制器
  final AnimationController controller;

  /// 构造
  const _DSOverlaySlideAnimation({
    Key? key,
    required this.controller,
    this.reverse = false,
    required this.child,
  }) : super(key: key);

  @override
  _DSOverlaySlideAnimationState createState() =>
      _DSOverlaySlideAnimationState();
}

/// 滑动动画
class _DSOverlaySlideAnimationState extends State<_DSOverlaySlideAnimation>
    with SingleTickerProviderStateMixin {
  ///
  static final Tween<Offset> reverseTweenOffset = Tween<Offset>(
    begin: const Offset(0, -40),
    end: const Offset(0, 0),
  );

  ///
  static final Tween<Offset> tweenOffset = Tween<Offset>(
    begin: const Offset(0, 40),
    end: const Offset(0, 0),
  );

  ///
  static final Tween<double> tweenOpacity = Tween<double>(begin: 0, end: 1);

  ///
  late final Animation<double> animation;

  ///
  late final Animation<Offset> animationOffset;

  ///
  late final Animation<double> animationOpacity;

  @override
  void initState() {
    animation =
        CurvedAnimation(parent: widget.controller, curve: Curves.decelerate);
    animationOffset =
        (widget.reverse ? reverseTweenOffset : tweenOffset).animate(animation);
    animationOpacity = tweenOpacity.animate(animation);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (_, child) {
        return Transform.translate(
          offset: animationOffset.value,
          child: Opacity(
            opacity: animationOpacity.value,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// 淡出淡入动画
class _DSOverlayFadeAnimation extends StatefulWidget {
  ///
  final Widget? child;

  ///
  final AnimationController controller;

  ///
  const _DSOverlayFadeAnimation({
    Key? key,
    required this.controller,
    this.child,
  }) : super(key: key);

  @override
  _DSOverlayFadeAnimationState createState() => _DSOverlayFadeAnimationState();
}

/// 淡出淡入动画
class _DSOverlayFadeAnimationState extends State<_DSOverlayFadeAnimation>
    with SingleTickerProviderStateMixin {
  ///
  static final Tween<double> tweenOpacity = Tween<double>(begin: 0, end: 1);

  ///
  late final Animation<double> animation;

  ///
  late final Animation<double> animationOpacity;

  @override
  void initState() {
    animation = CurvedAnimation(
      parent: widget.controller,
      curve: Curves.decelerate,
    );
    animationOpacity = tweenOpacity.animate(animation);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animationOpacity,
      child: widget.child,
    );
  }
}
