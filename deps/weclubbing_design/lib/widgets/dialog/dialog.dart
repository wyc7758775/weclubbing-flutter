import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';
import '../button/button.dart';
import '../divider/divider.dart';
import '../overlay/overlay.dart';
import '../text/text.dart';

part 'dialog_theme.dart';

/// 弹出框
class DSDialog extends StatelessWidget {
  /// 弹框键
  static const String _dialogKey = '_dialogKey';

  /// 弹框
  static DSOverlayFutureFunc show({
    String? titleText,
    String? messageText,
    String? labelText,
    Widget? contentWidget,
    String? cancelText = '取消',
    String? confirmText = '确定',
    VoidCallback? onCancel,
    VoidCallback? onConfirm,
    TextStyle? titleTextStyle,
    TextStyle? messageTextStyle,
    TextStyle? labelTextStyle,
    TextStyle? cancelTextStyle,
    TextStyle? confirmTextStyle,
    DSButtonThemeData? buttonThemeData,
    DSDialogThemeData? dialogThemeData,

    /// 请看 [DSOverlay.showAnimationWidget]
    Duration animationDuration = DSThemeAnimationDuration,
    Duration animationReverseDuration = DSThemeAnimationDuration,
    DSOverlayAnimation maskAnimation = DSOverlayFadeAnimation,
    DSOverlayAnimation contentAnimation = DSOverlayZoomInOutAnimation,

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
    late VoidCallback _onCancel;
    late VoidCallback _onConfirm;

    Widget _builder(DSOverlayFutureFunc cancel) {
      return DSDialogTheme.merge(
        data: dialogThemeData,
        child: DSDialog(
          titleText: titleText,
          messageText: messageText,
          labelText: labelText,
          contentWidget: contentWidget,
          cancelText: cancelText,
          confirmText: confirmText,
          onCancel: _onCancel,
          onConfirm: _onConfirm,
          titleTextStyle: titleTextStyle,
          messageTextStyle: messageTextStyle,
          labelTextStyle: labelTextStyle,
          cancelTextStyle: cancelTextStyle,
          confirmTextStyle: confirmTextStyle,
          buttonThemeData: buttonThemeData,
        ),
      );
    }

    Widget _contentAnimation(AnimationController controller,
        DSOverlayFutureFunc cancelFunc,
        Widget child,) {
      Widget _child = child;
      _child = contentAnimation(controller, cancelFunc, _child);
      _child = Align(child: _child);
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
      groupKey: _dialogKey,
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
    _onCancel = () async {
      await cancel();
      if (onCancel != null) {
        onCancel();
      }
    };
    _onConfirm = () async {
      await cancel();
      if (onConfirm != null) {
        onConfirm();
      }
    };
    return cancel;
  }

  /// 构造
  const DSDialog({
    Key? key,
    this.titleText,
    this.messageText,
    this.labelText,
    this.contentWidget,
    this.cancelText = '取消',
    this.confirmText = '确定',
    this.onCancel,
    this.onConfirm,
    this.titleTextStyle,
    this.messageTextStyle,
    this.labelTextStyle,
    this.cancelTextStyle,
    this.confirmTextStyle,
    this.buttonThemeData,
    this.dividerThemeData,
  }) : super(key: key);

  /// 标题文本
  final String? titleText;

  /// 内容文本
  final String? messageText;

  /// 说明文本文本
  final String? labelText;

  /// 内容组件
  final Widget? contentWidget;

  /// 取消按钮文本
  final String? cancelText;

  /// 确认按钮文本
  final String? confirmText;

  /// 点击取消按钮
  final VoidCallback? onCancel;

  /// 点击确认按钮
  final VoidCallback? onConfirm;

  /// 标题文本样式
  final TextStyle? titleTextStyle;

  /// 内容文本样式
  final TextStyle? messageTextStyle;

  /// 说明文本文本样式
  final TextStyle? labelTextStyle;

  /// 取消按钮文本文本样式
  final TextStyle? cancelTextStyle;

  /// 确认按钮文本文本样式
  final TextStyle? confirmTextStyle;

  /// 按钮主题
  final DSButtonThemeData? buttonThemeData;

  /// 分割线主题
  final DSDividerThemeData? dividerThemeData;

  /// 是否含有内容
  bool get hasContent =>
      messageText != null || labelText != null || contentWidget != null;

  /// 是否含有按钮
  bool get hasButton => cancelText != null || confirmText != null;

  @override
  Widget build(BuildContext context) {
    final _themeData = DSTheme.of(context);
    final _dialogThemeData = DSDialogTheme.of(context);
    final _buttonThemeData = DSButtonThemeData(
      buttonMediumSizeHeight: _dialogThemeData.buttonHeight,
      buttonNormalTypeBackgroundColor: _dialogThemeData.backgroundColor,
      buttonNormalTypeHighlightColor: _dialogThemeData.buttonActiveColor,
    ).merge(buttonThemeData);
    final _dividerThemeData = DSDividerThemeData(
      borderColor: _dialogThemeData.borderColor,
      borderWidth: _dialogThemeData.borderWidth,
    ).merge(dividerThemeData);
    final _titleTextStyle = (_themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
      color: _dialogThemeData.titleColor,
      fontSize: _dialogThemeData.titleFontSize,
    )
        .merge(titleTextStyle);
    final _messageTextStyle =
    (_themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
      color: _dialogThemeData.messageColor,
      fontSize: _dialogThemeData.messageFontSize,
    )
        .merge(messageTextStyle);
    final _labelTextStyle = (_themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
      color: _dialogThemeData.labelColor,
      fontSize: _dialogThemeData.labelFontSize,
    )
        .merge(labelTextStyle);
    final _cancelTextStyle =
    (_themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
      color: _dialogThemeData.cancelButtonColor,
      fontSize: _dialogThemeData.cancelButtonFontSize,
    )
        .merge(cancelTextStyle);
    final _confirmTextStyle =
    (_themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
      color: _dialogThemeData.confirmButtonColor,
      fontSize: _dialogThemeData.confirmButtonFontSize,
    )
        .merge(confirmTextStyle);
    return DSButtonTheme.merge(
      data: _buttonThemeData,
      child: DSDividerTheme.merge(
        data: _dividerThemeData,
        child: Container(
          width: _dialogThemeData.width,
          decoration: BoxDecoration(
            color: _dialogThemeData.backgroundColor,
            borderRadius:
            BorderRadius.circular(_dialogThemeData.borderRadius ?? 0),
          ),
          constraints: hasContent
              ? BoxConstraints(
            minHeight: _dialogThemeData.minHeight ?? 0,
          )
              : null,
          clipBehavior: Clip.hardEdge,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (titleText != null)
                Container(
                  width: _dialogThemeData.width,
                  height: _dialogThemeData.titleHeight,
                  padding: _dialogThemeData.titlePadding,
                  alignment: Alignment.center,
                  child: DSText(
                    data: titleText,
                    maxLines: 1,
                    style: _titleTextStyle,
                  ),
                ),
              if (hasContent)
                Container(
                  width: _dialogThemeData.width,
                  constraints: BoxConstraints(
                    minHeight: (_dialogThemeData.minHeight ?? 0) -
                        (_dialogThemeData.titleHeight ?? 0) -
                        (_dialogThemeData.buttonHeight ?? 0),
                  ),
                  padding: _dialogThemeData.contentPadding,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (contentWidget != null) contentWidget!,
                      if (messageText != null)
                        DSText(
                          data: messageText,
                          style: _messageTextStyle,
                        ),
                      if (labelText != null)
                        Padding(
                          padding:
                          _dialogThemeData.labelPadding ?? EdgeInsets.zero,
                          child: DSText(
                            data: labelText,
                            style: _labelTextStyle,
                          ),
                        ),
                    ],
                  ),
                ),
              if (hasButton)
                Padding(
                  padding: EdgeInsets.only(
                    left: _dialogThemeData.contentPadding?.left ?? 0,
                    right: _dialogThemeData.contentPadding?.right ?? 0,
                  ),
                  child: const DSDivider(),
                ),
              if (hasButton)
                SizedBox(
                  width: _dialogThemeData.width,
                  height: _dialogThemeData.buttonHeight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (cancelText != null)
                        Expanded(
                          child: DSButton(
                            round: false,
                            text: cancelText,
                            mainAxisSize: MainAxisSize.max,
                            onPress: onCancel,
                            textStyle: _cancelTextStyle,
                          ),
                        ),
                      // SizedBox(
                      //   height: _dialogThemeData.buttonSplitHeight,
                      //   child: const DSDivider(
                      //     direction: DSDividerDirection.vertical,
                      //   ),
                      // ),
                      if (cancelText != null && confirmText != null)
                        Container(
                          color: _dialogThemeData.buttonSplitColor,
                          width: _dialogThemeData.borderWidth,
                          height: _dialogThemeData.buttonSplitHeight,
                        ),
                      if (confirmText != null)
                        Expanded(
                          child: DSButton(
                            round: false,
                            text: confirmText,
                            mainAxisSize: MainAxisSize.max,
                            onPress: onConfirm,
                            textStyle: _confirmTextStyle,
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
