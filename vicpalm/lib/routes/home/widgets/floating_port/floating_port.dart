import 'dart:math';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

part 'floating_port_background.dart';
part 'floating_port_notifier.dart';

/// 主页模式切换按钮
class HomeFloatingPort extends StatefulWidget {
  /// 构造
  const HomeFloatingPort({
    Key? key,
    this.initOffset,
    this.delayedDuration = const Duration(seconds: 1),
    required this.offsetNotifier,
    required this.animation,
    required this.animationController,
    this.onChangeStart,
    this.onChanging,
    this.onChangeEnd,
  }) : super(key: key);

  /// 初始位置
  final Offset? initOffset;

  ///
  final Duration delayedDuration;

  ///
  final FloatingPortNotifier offsetNotifier;

  ///
  final Animation<double> animation;

  ///
  final AnimationController animationController;

  ///
  final VoidCallback? onChangeStart;

  ///
  final VoidCallback? onChanging;

  ///
  final VoidCallback? onChangeEnd;

  @override
  _HomeFloatingPortState createState() => _HomeFloatingPortState();
}

class _HomeFloatingPortState extends State<HomeFloatingPort>
    with SingleTickerProviderStateMixin {
  final _signController = Get.find<SignController>();

  final _userController = Get.find<UserController>();

  /// 当前位置
  late Offset _offset;

  bool _changingMode = false;

  @override
  void initState() {
    _offset = widget.initOffset ?? const Offset(0, 0);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: _offset.dx,
      top: _offset.dy,
      child: AnimatedBuilder(
        animation: widget.animation,
        builder: (context, child) => AbsorbPointer(
          absorbing: widget.animation.value != 0,
          child: Opacity(
            opacity: 1 - widget.animation.value,
            child: GestureDetector(
              onTap: _press,
              child: LongPressDraggable(
                child: _buildButton(),
                feedback: _buildButton(),
                childWhenDragging: const SizedBox.shrink(),
                onDraggableCanceled: _dragDone,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton() {
    return Container(
      width: 54 + 12,
      height: 54,
      padding: const EdgeInsets.only(left: 12, right: 1, top: 1, bottom: 1),
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
        color: Color(0xe6ffffff),
        boxShadow: [
          BoxShadow(
            color: Color(0x29000000),
            blurRadius: 3,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Container(
        width: 52,
        height: 52,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(26)),
          color: CustomTheme.primary,
          gradient: LinearGradient(
            colors: [
              Color(0xff2e6dff),
              Color(0xff5abdff),
            ],
          ),
        ),
        child: Obx(() {
          final _isMerchantMode = _userController.isMerchantMode;
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              DSIcon(
                icon: _isMerchantMode
                    ? Iconfont.iconBusiness
                    : Iconfont.iconCompanyPage,
                color: CustomTheme.white,
                size: 24,
              ),
              DSText(
                data: _isMerchantMode ? '购物模式' : '经营模式',
                style: CustomTheme.caption2.copyWith(
                  color: CustomTheme.white,
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Future<void> _press() async {
    if (!_signController.isSignIn) {
      Get.toNamed<void>(SignPageKeys.signIn);
      return;
    }

    if (_changingMode) {
      return;
    }

    widget.onChangeStart?.call();
    _changingMode = !_changingMode;
    await widget.animationController.forward();
    _userController.isMerchantMode = !_userController.isMerchantMode;
    widget.onChanging?.call();
    await Future<void>.delayed(widget.delayedDuration);
    await widget.animationController.reverse();
    _changingMode = !_changingMode;
    widget.offsetNotifier.value = _offset;
    widget.onChangeEnd?.call();
  }

  void _dragDone(Velocity velocity, Offset offset) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    const _minY = 56.0;
    final _maxY = widget.initOffset?.dy ?? height - 56;
    setState(() {
      _offset = Offset(0, max(_minY, min(offset.dy, _maxY)));
      widget.offsetNotifier.value = _offset;
    });
  }
}
