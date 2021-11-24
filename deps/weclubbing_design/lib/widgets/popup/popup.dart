import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../overlay/overlay.dart';

/// 弹出层
class DSPopup extends StatelessWidget {
  /// 弹框键
  static const String _key = '_key';

  /// 弹框
  static DSOverlayFutureFunc show({
    required Widget child,

    /// 请看 [DSOverlay.showAnimationWidget]
    Duration animationDuration = DSThemeAnimationDuration,
    Duration animationReverseDuration = DSThemeAnimationDuration,
    DSOverlayAnimation maskAnimation = DSOverlayFadeAnimation,
    DSOverlayAnimation contentAnimation = DSOverlaySlideUpDownAnimation,

    /// 请看[DSOverlay.showEnhancedWidget]
    DSOverlayBackButtonBehavior backButtonBehavior =
        DSOverlayBackButtonBehavior.close,
    Duration? duration,
    Color maskColor = const Color(0xB3000000),
    bool allowClick = false,
    bool clickClose = true,
    bool crossPage = false,
    bool onlyOne = true,
    bool enableKeyboardSafeArea = false,
    bool ignoreContentClick = false,
    DSOverlayFutureFunc? onShowStart,
    DSOverlayFutureFunc? onShow,
    DSOverlayFutureFunc? onShowEnd,
    DSOverlayFutureFunc? onCloseStart,
    DSOverlayFutureFunc? onClose,
    DSOverlayFutureFunc? onCloseEnd,
  }) {
    Widget _builder(DSOverlayFutureFunc cancel) {
      return DSPopup(
        child: child,
      );
    }

    Widget _contentAnimation(
      AnimationController controller,
      DSOverlayFutureFunc cancelFunc,
      Widget child,
    ) {
      Widget _child = child;
      _child = contentAnimation(controller, cancelFunc, _child);
      _child = Align(alignment: Alignment.bottomCenter, child: _child);
      return SafeArea(child: _child);
    }

    final cancel = DSOverlay.showAnimationWidget(
      /// 请看 [DSOverlay.showAnimationWidget]
      builder: _builder,
      animationDuration: animationDuration,
      animationReverseDuration: animationReverseDuration,
      maskAnimation: maskAnimation,
      contentAnimation: _contentAnimation,

      /// 请看[DSOverlay.showEnhancedWidget]
      groupKey: _key,
      backButtonBehavior: backButtonBehavior,
      duration: duration,
      maskColor: maskColor,
      allowClick: allowClick,
      clickClose: clickClose,
      crossPage: crossPage,
      onlyOne: onlyOne,
      enableKeyboardSafeArea: enableKeyboardSafeArea,
      ignoreContentClick: ignoreContentClick,
      onShowStart: onShowStart,
      onShow: onShow,
      onShowEnd: onShowEnd,
      onCloseStart: onCloseStart,
      onClose: onClose,
      onCloseEnd: onCloseEnd,
    );
    return cancel;
  }

  /// 构造
  const DSPopup({
    Key? key,
    required this.child,
  }) : super(key: key);

  /// 自定义内容
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(color: Colors.transparent, child: child);
  }
}
