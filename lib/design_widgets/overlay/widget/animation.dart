// ignore_for_file: non_constant_identifier_names
part of 'widget.dart';

/// 警告对话框动画
Widget DSOverlayDialogAnimation(
  AnimationController controller,
  DSOverlayFutureFunc cancelFunc,
  Widget child,
) =>
    DSOverlayFadeAnimation(
      controller: controller,
      child: child,
    );

/// 通知动画
Widget DSOverlayNotificationAnimation(
  AnimationController controller,
  DSOverlayFutureFunc cancelFunc,
  Widget child,
) =>
    DSOverlayNormalAnimation(
      controller: controller,
      reverse: true,
      child: child,
    );

/// 文字动画
Widget DSOverlayTextAnimation(
  AnimationController controller,
  DSOverlayFutureFunc cancelFunc,
  Widget child,
) =>
    DSOverlayNormalAnimation(
      controller: controller,
      child: child,
    );

/// 加载动画
Widget DSOverlayLoadingAnimation(
  AnimationController controller,
  DSOverlayFutureFunc cancelFunc,
  Widget child,
) =>
    DSOverlayFadeAnimation(
      controller: controller,
      child: child,
    );

///
Widget DSOverlayAttachedAnimation(
  AnimationController controller,
  DSOverlayFutureFunc cancelFunc,
  Widget child,
) =>
    DSOverlayFadeAnimation(
      controller: controller,
      child: child,
    );

///
class DSOverlayNormalAnimation extends StatefulWidget {
  /// 子部件
  final Widget child;

  /// 反转
  final bool reverse;

  /// 动画控制器
  final AnimationController controller;

  /// 构造
  const DSOverlayNormalAnimation({
    Key? key,
    required this.controller,
    this.reverse = false,
    required this.child,
  }) : super(key: key);

  @override
  _DSOverlayNormalAnimationState createState() =>
      _DSOverlayNormalAnimationState();
}

///
class _DSOverlayNormalAnimationState extends State<DSOverlayNormalAnimation>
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
class DSOverlayFadeAnimation extends StatefulWidget {
  ///
  final Widget? child;

  ///
  final AnimationController controller;

  ///
  const DSOverlayFadeAnimation({
    Key? key,
    required this.controller,
    this.child,
  }) : super(key: key);

  @override
  _DSOverlayFadeAnimationState createState() => _DSOverlayFadeAnimationState();
}

///
class _DSOverlayFadeAnimationState extends State<DSOverlayFadeAnimation>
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
