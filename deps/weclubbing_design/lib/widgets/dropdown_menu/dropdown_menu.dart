// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../theme/theme_2.dart';

import '../button/button.dart';
import '../overlay/overlay.dart';

part 'dropdown_menu_theme.dart';

///
typedef DSDropdownMenuBuilder = Widget Function(
    BuildContext context, DSOverlayFutureFunc action);

/// 下拉菜单按钮
class DSDropdownMenuButton extends StatefulWidget {
  /// 构造
  const DSDropdownMenuButton({
    Key? key,
    this.buttonThemeData,
    required this.dropdownMenuBuilder,
    this.builder,
    this.activeBuilder,
    this.child,

    /// 请看 [DSOverlay.showAttachedWidget]
    this.verticalOffset = 0.0,
    this.horizontalOffset = 0.0,
    this.enableSafeArea = true,

    /// 请看 [DSOverlay.showAnimationWidget]
    this.animationDuration = DSThemeAnimationDuration,
    this.animationReverseDuration,
    this.maskAnimation,
    this.contentAnimation,

    /// 请看 [DSOverlay.showEnhancedWidget]
    this.backButtonBehavior,
    this.duration,
    this.maskColor = Colors.transparent,
    this.allowClick = true,
    this.clickClose = true,
    this.crossPage = false,
    this.onlyOne = true,
    this.enableKeyboardSafeArea = true,
    this.ignoreContentClick = false,
    this.onShowStart,
    this.onShow,
    this.onShowEnd,
    this.onCloseStart,
    this.onClose,
    this.onCloseEnd,
  })  : assert(builder != null || child != null),
        super(key: key);

  /// 按钮主题
  final DSButtonThemeData? buttonThemeData;

  /// 构建器
  final DSDropdownMenuBuilder dropdownMenuBuilder;

  /// 构建器
  final DSDropdownMenuBuilder? builder;

  /// 构建器
  final DSDropdownMenuBuilder? activeBuilder;

  /// 子元素
  final Widget? child;

  /// 请看 [DSOverlay.showAttachedWidget]
  final double verticalOffset;
  final double horizontalOffset;
  final bool enableSafeArea;

  /// 请看 [DSOverlay.showAnimationWidget]
  final Duration animationDuration;
  final Duration? animationReverseDuration;
  final DSOverlayAnimation? maskAnimation;
  final DSOverlayAnimation? contentAnimation;

  /// 请看 [DSOverlay.showEnhancedWidget]
  final DSOverlayBackButtonBehavior? backButtonBehavior;
  final Duration? duration;
  final Color maskColor;
  final bool allowClick;
  final bool clickClose;
  final bool crossPage;
  final bool onlyOne;
  final bool enableKeyboardSafeArea;
  final bool ignoreContentClick;
  final DSOverlayFutureFunc? onShowStart;
  final DSOverlayFutureFunc? onShow;
  final DSOverlayFutureFunc? onShowEnd;
  final DSOverlayFutureFunc? onCloseStart;
  final DSOverlayFutureFunc? onClose;
  final DSOverlayFutureFunc? onCloseEnd;

  @override
  _DSDropdownMenuButton createState() => _DSDropdownMenuButton();
}

class _DSDropdownMenuButton extends State<DSDropdownMenuButton> {
  /// 键
  static const _groupKey = 'dropdownMenuKey';

  /// 是否激活
  bool _active = false;

  /// 活动标记
  int _mark = 0;

  /// 关闭
  DSOverlayFutureFunc? _cancel;

  @override
  Widget build(BuildContext context) {
    late Widget _button;
    Future<void> _show() async => show(context);
    if (_active && widget.activeBuilder != null) {
      _button = widget.activeBuilder!(context, _show);
    } else if (!_active && widget.builder != null) {
      _button = widget.builder!(context, _show);
    } else {
      _button = DSButtonTheme.merge(
        data: widget.buttonThemeData,
        child: DSButton(
          onPress: _show,
          child: widget.child,
        ),
      );
    }
    return _active && widget.allowClick
        ? IgnorePointer(child: _button)
        : _button;
  }

  /// 点击
  Future<void> show(BuildContext context) async {
    if (_active) {
      if (_cancel != null) {
        _cancel!();
        _cancel = null;
      }
      return;
    }
    _mark += 1;
    final __mark = _mark;
    final dropdownMenuThemeData = DSDropdownMenuTheme.of(context);
    _cancel = DSOverlay.showAttachedWidget(
      /// 请看 [DSOverlay.showAttachedWidget]
      targetContext: context,
      attachedBuilder: (cancel) => DSDropdownMenuScope(
        cancel: cancel,
        child: Builder(
          builder: (context) => Container(
            width: double.infinity,
            color: dropdownMenuThemeData.dropdownMenuBackgroundColor,
            child: widget.dropdownMenuBuilder(context, _cancel!),
          ),
        ),
      ),
      verticalOffset: widget.verticalOffset,
      horizontalOffset: widget.horizontalOffset,
      preferDirection: DSOverlayPreferDirection.bottomCenter,
      forceDirection: true,
      enableSafeArea: widget.enableSafeArea,

      /// 请看 [DSOverlay.showAnimationWidget]
      animationDuration: widget.animationDuration,
      animationReverseDuration: widget.animationReverseDuration,
      maskAnimation: widget.maskAnimation,
      contentAnimation: (
        controller,
        cancelFunc,
        child,
      ) =>
          ClipRect(
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            DSOverlayFadeAnimation(
              controller,
              cancelFunc,
              Listener(
                onPointerDown: (_) => cancelFunc(),
                behavior: HitTestBehavior.opaque,
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: dropdownMenuThemeData.dropdownMenuMaskColor,
                ),
              ),
            ),
            DSDropdownMenuAnimation(controller, cancelFunc, child),
          ],
        ),
      ),

      /// 请看 [DSOverlay.showEnhancedWidget]
      groupKey: _groupKey,
      backButtonBehavior: widget.backButtonBehavior,
      duration: widget.duration,
      maskColor: widget.maskColor,
      allowClick: widget.allowClick,
      clickClose: widget.clickClose,
      crossPage: widget.crossPage,
      onlyOne: widget.onlyOne,
      enableKeyboardSafeArea: widget.enableKeyboardSafeArea,
      ignoreContentClick: widget.ignoreContentClick,
      onShowStart: () async {
        _setActive(value: true, mark: __mark);
        if (widget.onShowStart != null) {
          widget.onShowStart!();
        }
      },
      onShow: widget.onShow,
      onShowEnd: widget.onShowEnd,
      onCloseStart: () async {
        _setActive(value: false, mark: __mark);
        if (widget.onCloseStart != null) {
          widget.onCloseStart!();
        }
      },
      onClose: widget.onClose,
      onCloseEnd: widget.onCloseEnd,
    );
  }

  /// 切换激活状态
  void _setActive({
    required bool value,
    required int mark,
  }) {
    if (_mark != mark) {
      return;
    }
    if (_active != value) {
      setState(() {
        _active = value;
      });
    }
  }
}

/// 作用域
class DSDropdownMenuScope extends InheritedWidget {
  /// 构造
  const DSDropdownMenuScope({
    Key? key,
    required this.cancel,
    required Widget child,
  }) : super(key: key, child: child);

  /// 取消函数
  final DSOverlayFutureFunc cancel;

  /// 上下文
  static DSDropdownMenuScope of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<DSDropdownMenuScope>();
    if (scope == null) {
      throw 'DropdownMenuAction must be a child widget of DropdownMenu';
    }
    return scope;
  }

  @override
  bool updateShouldNotify(DSDropdownMenuScope oldWidget) {
    return cancel != oldWidget.cancel;
  }
}

/// 动画
Widget DSDropdownMenuAnimation(
  AnimationController controller,
  DSOverlayFutureFunc cancelFunc,
  Widget child,
) =>
    _DSDropdownMenuAnimation(
      controller: controller,
      child: child,
    );

class _DSDropdownMenuAnimation extends StatefulWidget {
  /// 子部件
  final Widget child;

  /// 动画控制器
  final AnimationController controller;

  /// 构造
  const _DSDropdownMenuAnimation({
    Key? key,
    required this.controller,
    required this.child,
  }) : super(key: key);

  @override
  _DSDropdownMenuAnimationState createState() =>
      _DSDropdownMenuAnimationState();
}

/// 滑动动画
class _DSDropdownMenuAnimationState extends State<_DSDropdownMenuAnimation>
    with SingleTickerProviderStateMixin {
  ///
  static final Tween<Offset> _tweenOffset = Tween<Offset>(
    begin: const Offset(0, -40),
    end: const Offset(0, 0),
  );

  ///
  static final Tween<double> _tweenOpacity = Tween<double>(begin: 0, end: 1);

  ///
  late final Animation<double> _animation;

  ///
  late final Animation<Offset> _animationOffset;

  ///
  late final Animation<double> _animationOpacity;

  @override
  void initState() {
    _animation =
        CurvedAnimation(parent: widget.controller, curve: Curves.decelerate);
    _animationOffset = _tweenOffset.animate(_animation);
    _animationOpacity = _tweenOpacity.animate(_animation);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (_, child) {
        return Transform.translate(
          offset: _animationOffset.value,
          child: Opacity(
            opacity: _animationOpacity.value,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}
