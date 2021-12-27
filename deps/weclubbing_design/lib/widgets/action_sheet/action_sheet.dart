import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import '../../theme/theme.dart';
import '../button/button.dart';
import '../overlay/overlay.dart';

part 'action_sheet_item.dart';
part 'action_sheet_theme.dart';

/// 点击回调
typedef DSActionSheetCallback = void Function(
    DSActionSheetItem actionSheetItem, int index);

/// 动作面板
class DSActionSheet extends StatelessWidget {
  /// 弹框键
  static const String _actionSheetKey = '_actionSheetKey';

  /// 弹框
  static DSOverlayFutureFunc show({
    List<DSActionSheetItem>? actions,
    String? titleText,
    String? cancelText,
    bool fullWidth = false,
    VoidCallback? onCancel,
    DSActionSheetCallback? onSelect,
    TextStyle? textStyle,
    TextStyle? titleTextStyle,
    TextStyle? cancelTextStyle,
    DSButtonThemeData? buttonThemeData,
    DSActionSheetThemeData? actionSheetThemeData,
    Widget? child,

    /// 请看 [DSOverlay.showAnimationWidget]
    Duration animationDuration = DSThemeAnimationDuration,
    Duration animationReverseDuration = DSThemeAnimationDuration,
    DSOverlayAnimation maskAnimation = DSOverlayFadeAnimation,
    DSOverlayAnimation contentAnimation = DSOverlaySlideUpDownAnimation,

    /// 请看[DSOverlay.showEnhancedWidget]
    DSOverlayBackButtonBehavior backButtonBehavior =
        DSOverlayBackButtonBehavior.close,
    Duration? duration,
    Color maskColor = const Color(0x80000000),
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
    late DSActionSheetCallback _onSelect;

    Widget _builder(DSOverlayFutureFunc cancel) {
      return DSActionSheetTheme.merge(
        data: actionSheetThemeData,
        child: DSActionSheet(
          actions: actions,
          titleText: titleText,
          cancelText: cancelText,
          fullWidth: fullWidth,
          onCancel: _onCancel,
          onSelect: _onSelect,
          textStyle: textStyle,
          titleTextStyle: titleTextStyle,
          cancelTextStyle: cancelTextStyle,
          buttonThemeData: buttonThemeData,
          child: child,
        ),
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
      groupKey: _actionSheetKey,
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
    _onSelect = (v, i) async {
      await cancel();
      if (onSelect != null) {
        onSelect(v, i);
      }
    };
    return cancel;
  }

  /// 构造
  const DSActionSheet({
    Key? key,
    this.actions,
    this.titleText,
    this.cancelText,
    this.fullWidth = false,
    this.onCancel,
    this.onSelect,
    this.textStyle,
    this.titleTextStyle,
    this.cancelTextStyle,
    this.buttonThemeData,
    this.child,
  }) : super(key: key);

  /// 菜单选项
  final List<DSActionSheetItem>? actions;

  /// 顶部标题
  final String? titleText;

  /// 取消按钮文字
  final String? cancelText;

  /// 宽度撑满
  final bool fullWidth;

  /// 取消按钮回调
  final VoidCallback? onCancel;

  /// 选中选项回调
  final DSActionSheetCallback? onSelect;

  /// 选项文本样式
  final TextStyle? textStyle;

  /// 标题文本样式
  final TextStyle? titleTextStyle;

  /// 取消按钮文本样式
  final TextStyle? cancelTextStyle;

  /// 按钮主题
  final DSButtonThemeData? buttonThemeData;

  /// 自定义内容
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    if (actions == null && child == null) {
      return const SizedBox();
    }
    final _actionSheetThemeData = DSActionSheetTheme.of(context);
    final _buttonThemeData = DSButtonTheme.of(context)
        .copyWith(
          buttonMediumSizeHeight: _actionSheetThemeData.actionSheetItemHeight,
          buttonNormalTypeTextColor: _actionSheetThemeData.actionSheetItemColor,
          buttonNormalTypeBackgroundColor:
              _actionSheetThemeData.actionSheetItemBackgroundColor,
          buttonNormalTypeHighlightColor:
              _actionSheetThemeData.actionSheetItemHighlightColor,
        )
        .merge(buttonThemeData);
    final constraints = BoxConstraints(
      maxWidth: fullWidth
          ? double.infinity
          : _actionSheetThemeData.actionSheetMaxWidth!,
      maxHeight: MediaQuery.of(context).size.height *
          _actionSheetThemeData.actionSheetMaxHeightRatio!,
    );
    // 内容是否溢出
    bool isOverflow = false;
    if (child == null) {
      double totalHeight =
          actions!.length * _actionSheetThemeData.actionSheetItemHeight!;
      if (titleText != null) {
        totalHeight += _actionSheetThemeData.actionSheetTitleHeight!;
      }
      if (cancelText != null) {
        totalHeight += _actionSheetThemeData.actionSheetItemHeight!;
      }
      isOverflow = totalHeight > constraints.maxHeight;
    }
    return DSButtonTheme(
      data: _buttonThemeData,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
              _actionSheetThemeData.actionSheetBorderRadius!),
          color: _actionSheetThemeData.actionSheetBackgroundColor,
        ),
        constraints: constraints,
        margin: _actionSheetThemeData.actionSheetMargin,
        clipBehavior: Clip.hardEdge,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            buildTitle(_actionSheetThemeData),
            if (isOverflow)
              Expanded(
                child: ListView(
                  children: buildActions(_actionSheetThemeData),
                ),
              )
            else
              ...buildActions(_actionSheetThemeData),
            ...buildCancel(_actionSheetThemeData)
          ],
        ),
      ),
    );
  }

  ///  标题
  Widget buildTitle(DSActionSheetThemeData actionSheetThemeData) {
    if (titleText == null) {
      return const SizedBox();
    }
    final _titleTextStyle = TextStyle(
      color: actionSheetThemeData.actionSheetTitleColor,
      fontSize: actionSheetThemeData.actionSheetTitleFontSize,
    ).merge(textStyle).adaptTextStyle;
    return Container(
      height: actionSheetThemeData.actionSheetTitleHeight,
      padding: actionSheetThemeData.actionSheetTitlePadding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[Text(titleText!, style: _titleTextStyle)],
      ),
    );
  }

  /// 选项
  List<Widget> buildActions(DSActionSheetThemeData actionSheetThemeData) {
    if (child != null) {
      return [child!];
    }
    final List<Widget> widgets = [];
    final _textStyle = TextStyle(
      color: actionSheetThemeData.actionSheetItemColor,
      fontSize: actionSheetThemeData.actionSheetItemFontSize,
    ).merge(textStyle).adaptTextStyle;
    final _length = actions!.length;
    for (int i = 0; i < _length; i++) {
      final DSActionSheetItem action = actions![i];
      widgets.add(
        DSButton(
          padding: actionSheetThemeData.actionSheetItemPadding,
          round: false,
          text: action.name,
          textStyle: _textStyle.copyWith(
            color: action.color ??
                (action.disabled
                    ? actionSheetThemeData.actionSheetItemDisabledColor
                    : null),
          ),
          mainAxisSize: MainAxisSize.max,
          onPress: () {
            if (onSelect != null) {
              onSelect!(action, i);
            }
          },
        ),
      );
      if (i < _length - 1) {
        widgets.add(buildBorder(actionSheetThemeData));
      }
    }
    return widgets;
  }

  /// 取消按钮
  List<Widget> buildCancel(DSActionSheetThemeData actionSheetThemeData) {
    if (cancelText == null) {
      return [];
    }
    final _cancelTextStyle = TextStyle(
      color: actionSheetThemeData.actionSheetItemCancelColor,
      fontSize: actionSheetThemeData.actionSheetItemFontSize,
    ).merge(textStyle).adaptTextStyle;
    return [
      buildBorder(actionSheetThemeData, padding: EdgeInsets.zero),
      DSButton(
        padding: actionSheetThemeData.actionSheetItemPadding,
        round: false,
        text: cancelText,
        textStyle: _cancelTextStyle,
        mainAxisSize: MainAxisSize.max,
        onPress: () {
          if (onCancel != null) {
            onCancel!();
          }
        },
      )
    ];
  }

  ///
  Widget buildBorder(
    DSActionSheetThemeData actionSheetThemeData, {
    EdgeInsetsGeometry? padding,
  }) {
    return Row(
      children: [
        Expanded(
          child: Container(
            margin: padding ??
                EdgeInsets.only(
                  left: actionSheetThemeData.actionSheetItemPadding!.left,
                  right: actionSheetThemeData.actionSheetItemPadding!.right,
                ),
            color: actionSheetThemeData.actionSheetItemBorderColor,
            height: actionSheetThemeData.actionSheetItemBorderWidth,
          ),
        ),
      ],
    );
  }
}
