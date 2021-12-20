import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../icon/icon.dart';
import '../loading/loading.dart';
import '../overlay/overlay.dart';
import '../text/text.dart';

part 'toast_theme.dart';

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
class DSToast extends StatelessWidget {
  /// 键
  static const String toastKey = '_toastKey';

  /// 显示
  static DSOverlayFutureFunc show({
    /// [DSToastWidget]
    DSToastType? type = DSToastType.text,
    AlignmentGeometry? align,
    DSToastPosition? position,
    String? text,
    Widget? textWidget,
    IconData? icon,
    TextAlign? textAlign,
    bool multiline = false,
    int? maxLines,
    DSOverlayBuilder? loadingBuilder,
    EdgeInsetsGeometry? padding,
    TextStyle? textStyle,
    DSToastThemeData? toastThemeData,

    /// [DSOverlay.showAnimationWidget]

    /// 请看 [DSOverlay.showAnimationWidget]
    Duration animationDuration = DSThemeAnimationDuration,
    Duration animationReverseDuration = DSThemeAnimationDuration,
    DSOverlayAnimation maskAnimation = DSOverlayFadeAnimation,
    DSOverlayAnimation? contentAnimation,

    /// 请看[DSOverlay.showEnhancedWidget]
    DSOverlayBackButtonBehavior? backButtonBehavior,
    Duration? duration,
    Color maskColor = Colors.transparent,
    bool allowClick = true,
    bool clickClose = false,
    bool crossPage = true,
    bool onlyOne = true,
    bool enableKeyboardSafeArea = true,
    bool ignoreContentClick = false,
    DSOverlayFutureFunc? onShowStart,
    DSOverlayFutureFunc? onShow,
    DSOverlayFutureFunc? onShowEnd,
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
    DSOverlayAnimation? __contentAnimation = contentAnimation;
    // 位置
    AlignmentGeometry? _align = align;
    switch (_position) {
      case DSToastPosition.top:
        __contentAnimation ??= DSOverlaySlideDownUpAnimation;
        _align ??= const Alignment(0, -0.8);
        break;
      case DSToastPosition.center:
        __contentAnimation ??= DSOverlayFadeAnimation;
        _align ??= const Alignment(0, 0);
        break;
      case DSToastPosition.bottom:
        __contentAnimation ??= DSOverlaySlideUpDownAnimation;
        _align ??= const Alignment(0, 0.8);
        break;
    }
    Widget _builder(DSOverlayFutureFunc cancel) {
      return DSToastTheme.merge(
        data: toastThemeData,
        child: DSToast(
          cancel: cancel,
          type: type,
          text: text,
          textWidget: textWidget,
          icon: icon,
          textAlign: textAlign,
          multiline: multiline,
          maxLines: maxLines,
          loadingBuilder: loadingBuilder,
          padding: padding,
          textStyle: textStyle,
        ),
      );
    }

    Widget _contentAnimation(
      AnimationController controller,
      DSOverlayFutureFunc cancelFunc,
      Widget child,
    ) {
      Widget _child = child;
      if (__contentAnimation != null) {
        _child = __contentAnimation(controller, cancelFunc, _child);
      }
      if (_align != null) {
        _child = Align(alignment: _align, child: _child);
      }
      return SafeArea(child: _child);
    }

    return DSOverlay.showAnimationWidget(
      /// 请看 [DSOverlay.showAnimationWidget]
      builder: _builder,
      animationDuration: animationDuration,
      animationReverseDuration: animationReverseDuration,
      maskAnimation: maskAnimation,
      contentAnimation: _contentAnimation,

      /// 请看[DSOverlay.showEnhancedWidget]
      groupKey: toastKey,
      backButtonBehavior: _backButtonBehavior,
      duration: _duration,
      maskColor: maskColor,
      allowClick: _allowClick,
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
  }

  /// 构造
  const DSToast({
    Key? key,
    required this.cancel,
    this.type = DSToastType.text,
    this.textWidget,
    this.text,
    this.icon,
    this.textAlign,
    this.multiline = false,
    this.maxLines,
    this.loadingBuilder,
    this.padding,
    this.textStyle,
  }) : super(key: key);

  /// 取消
  final DSOverlayFutureFunc cancel;

  /// 类型
  final DSToastType? type;

  /// 文本
  final String? text;

  /// 文本组件
  final Widget? textWidget;

  /// 图标
  final IconData? icon;

  /// 文字对齐
  final TextAlign? textAlign;

  /// 多行
  final bool multiline;

  /// 多行
  final int? maxLines;

  /// 加载构建
  final DSOverlayBuilder? loadingBuilder;

  /// 内边距
  final EdgeInsetsGeometry? padding;

  /// 文本样式
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final _themeData = DSTheme.of(context);
        final _toastThemeData = DSToastTheme.of(context);
        final _textStyle = (_themeData.textThemeData.body ?? const TextStyle())
            .copyWith(
                fontSize: _toastThemeData.textFontSize,
                color: _toastThemeData.textColor)
            .merge(textStyle);
        final isIconType = type != DSToastType.text || icon != null;
        IconData? _icon = icon;
        Widget? _iconWidget;
        if (isIconType && _icon == null) {
          switch (type!) {
            case DSToastType.text:
              break;
            case DSToastType.loading:
              if (loadingBuilder != null) {
                _iconWidget = loadingBuilder!(cancel);
              } else {
                _iconWidget = DSLoadingTheme(
                  data: DSLoadingThemeData(
                    loadingSize: _toastThemeData.iconSize,
                    loadingColor: _toastThemeData.iconColor,
                  ),
                  child: const DSLoading(type: DSLoadingType.circular),
                );
              }
              break;
            case DSToastType.success:
              _icon = Icons.check_circle_outline;
              break;
            case DSToastType.error:
              _icon = Icons.remove_circle_outline;
              break;
            case DSToastType.warn:
              _icon = Icons.error_outline;
              break;
            case DSToastType.network:
              _icon = Icons.wifi;
              break;
          }
        }
        if (_icon != null) {
          _iconWidget = DSIcon(
            icon: _icon,
            size: _toastThemeData.iconSize,
            color: _toastThemeData.iconColor,
          );
        }
        final _maxLines =
            multiline ? (maxLines ?? 2) : (maxLines ?? (isIconType ? 2 : 1));
        return Container(
          width: isIconType ? _toastThemeData.iconTypeWidth : null,
          height: isIconType ? _toastThemeData.iconTypeHeight : null,
          constraints: !isIconType
              ? constraints.copyWith(
                  minWidth: _toastThemeData.textTypeMinWidth,
                  minHeight: _toastThemeData.textTypeMinHeight,
                  maxWidth: constraints.biggest.width *
                      (_toastThemeData.textTypeMaxWidthRatio ?? 1),
                )
              : null,
          padding: padding ??
              (isIconType
                  ? _toastThemeData.iconTypePadding
                  : _toastThemeData.textTypePadding),
          decoration: BoxDecoration(
            color: _toastThemeData.backgroundColor,
            borderRadius:
                BorderRadius.circular(_toastThemeData.borderRadius ?? 0),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_iconWidget != null) _iconWidget,
              if (_iconWidget != null)
                SizedBox(height: _toastThemeData.iconTextSpacer),
              if (textWidget != null || (text != null && text!.isNotEmpty))
                if (textWidget != null)
                  textWidget!
                else
                  DSText(
                    data: text,
                    style: _textStyle,
                    textAlign: textAlign ?? TextAlign.center,
                    softWrap: _maxLines > 1,
                    maxLines: _maxLines,
                    overflow: TextOverflow.clip,
                  ),
            ],
          ),
        );
      },
    );
  }
}
