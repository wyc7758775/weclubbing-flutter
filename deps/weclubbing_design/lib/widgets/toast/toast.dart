// ignore_for_file: avoid_classes_with_only_static_members
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../icon/icon.dart';
import '../loading/loading.dart';
import '../overlay/overlay.dart';
import '../text/text.dart';

part 'toast_theme.dart';

part 'toast_widget.dart';

/// 轻提示类型
enum DSToastType {
  /// 文字
  text,

  /// 加载
  loading,

  /// 成功
  success,

  /// 失败
  error,

  /// 警告
  warn,

  /// 网络
  network,
}

/// 轻提示位置
enum DSToastPosition {
  /// 顶部
  top,

  /// 中间
  center,

  /// 底部
  bottom,
}

/// 轻提示
class DSToast {
  /// 键
  static const String toastKey = '_toastKey';

  /// 显示
  static DSOverlayFutureFunc show({
    /// [DSToastWidget]
    DSToastType? type = DSToastType.text,
    DSToastPosition? position,
    String? text,
    IconData? icon,
    DSOverlayBuilder? loadingBuilder,
    EdgeInsetsGeometry? padding,
    TextStyle? textStyle,
    DSToastThemeData? toastThemeData,

    /// [DSOverlay.showAnimationWidget]
    DSOverlayWrapAnimation? wrapAnimation,
    DSOverlayWrapAnimation? wrapOverlayAnimation,
    AlignmentGeometry? align,
    Color backgroundColor = Colors.transparent,
    Duration? duration,
    Duration animationDuration = const Duration(milliseconds: 250),
    Duration animationReverseDuration = const Duration(milliseconds: 250),
    DSOverlayBackButtonBehavior? backButtonBehavior,
    bool enableKeyboardSafeArea = true,
    bool crossPage = true,
    bool clickClose = false,
    bool allowClick = true,
    bool ignoreContentClick = false,
    bool onlyOne = true,
    DSOverlayFutureFunc? onCloseStart,
    DSOverlayFutureFunc? onClose,
    DSOverlayFutureFunc? onCloseEnd,
  }) {
    final isIconType = type != DSToastType.text || icon != null;
    final isLoadingType = type == DSToastType.loading;
    // 位置，文本默认在下，其它在中
    final DSToastPosition _position = position ??
        (isIconType ? DSToastPosition.center : DSToastPosition.bottom);
    // 动画持续时间，加载不关闭，其它2秒后关闭
    final Duration? _duration =
        isLoadingType ? null : const Duration(seconds: 2);
    // 点击穿透，加载不穿透，其它穿透
    final bool _allowClick = !isLoadingType;
    // 安卓物理返回，加载忽略，其它关闭
    final DSOverlayBackButtonBehavior _backButtonBehavior = isLoadingType
        ? DSOverlayBackButtonBehavior.ignore
        : DSOverlayBackButtonBehavior.close;
    // 动画
    DSOverlayWrapAnimation? _wrapAnimation = wrapAnimation;
    // 位置
    AlignmentGeometry? _align = align;
    switch (_position) {
      case DSToastPosition.top:
        _wrapAnimation ??= DSOverlaySlideDownUpAnimation;
        _align ??= const Alignment(0, -0.8);
        break;
      case DSToastPosition.center:
        _wrapAnimation ??= DSOverlayFadeAnimation;
        _align ??= const Alignment(0, 0);
        break;
      case DSToastPosition.bottom:
        _wrapAnimation ??= DSOverlaySlideUpDownAnimation;
        _align ??= const Alignment(0, 0.8);
        break;
    }
    Widget _builder(DSOverlayFutureFunc cancel) {
      return DSToastWidget(
        cancel: cancel,
        type: type,
        text: text,
        icon: icon,
        loadingBuilder: loadingBuilder,
        padding: padding,
        textStyle: textStyle,
        toastThemeData: toastThemeData,
      );
    }

    Widget _wrapOverlayAnimation(
      AnimationController controller,
      DSOverlayFutureFunc cancelFunc,
      Widget child,
    ) {
      Widget _child = child;
      if (wrapOverlayAnimation != null) {
        _child = wrapOverlayAnimation(controller, cancelFunc, _child);
      }
      if (_align != null) {
        _child = Align(alignment: _align, child: _child);
      }
      return SafeArea(child: _child);
    }

    return DSOverlay.showAnimationWidget(
      builder: _builder,
      groupKey: toastKey,
      wrapAnimation: _wrapAnimation,
      wrapOverlayAnimation: _wrapOverlayAnimation,
      backgroundColor: backgroundColor,
      backButtonBehavior: _backButtonBehavior,
      duration: _duration,
      animationDuration: animationDuration,
      animationReverseDuration: animationReverseDuration,
      enableKeyboardSafeArea: enableKeyboardSafeArea,
      crossPage: crossPage,
      clickClose: clickClose,
      allowClick: _allowClick,
      ignoreContentClick: ignoreContentClick,
      onlyOne: onlyOne,
      onCloseStart: onCloseStart,
      onClose: onClose,
      onCloseEnd: onCloseEnd,
    );
  }
}
