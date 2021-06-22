import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../text/text.dart';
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
  static const String _pickerKey = '_pickerKey';

  /// 弹框
  static DSOverlayFutureFunc show({
    List<DSActionSheetItem>? actions,
    String? titleText,
    String? cancelText,
    bool fullWidth = false,
    VoidCallback? onCancel,
    Function(DSActionSheetItem actionSheetItem, int index)? onSelect,
    TextStyle? textStyle,
    TextStyle? titleTextStyle,
    TextStyle? cancelTextStyle,
    DSButtonThemeData? buttonThemeData,
    DSActionSheetThemeData? actionSheetThemeData,
    Widget? child,

    /// [DSOverlay.showAnimationWidget]
    DSOverlayAnimation? maskAnimation = DSOverlayFadeAnimation,
    DSOverlayAnimation? contentAnimation = DSOverlaySlideUpDownAnimation,
    Color maskColor = const Color(0xB3000000),
    Duration? duration,
    Duration animationDuration = const Duration(milliseconds: 250),
    Duration animationReverseDuration = const Duration(milliseconds: 250),
    DSOverlayBackButtonBehavior backButtonBehavior =
        DSOverlayBackButtonBehavior.ignore,
    bool enableKeyboardSafeArea = false,
    bool crossPage = false,
    bool clickClose = true,
    bool allowClick = false,
    bool ignoreContentClick = false,
    bool onlyOne = true,
    DSOverlayFutureFunc? onCloseStart,
    DSOverlayFutureFunc? onClose,
    DSOverlayFutureFunc? onCloseEnd,
  }) {
    // late DSPickerCallback _onCancel;
    // late DSPickerCallback _onConfirm;

    Widget _builder(DSOverlayFutureFunc cancel) {
      return DSActionSheet(
        actions: actions,
        titleText: titleText,
        cancelText: cancelText,
        fullWidth: fullWidth,
        onCancel: onCancel,
        onSelect: onSelect,
        textStyle: textStyle,
        titleTextStyle: titleTextStyle,
        cancelTextStyle: cancelTextStyle,
        buttonThemeData: buttonThemeData,
        actionSheetThemeData: actionSheetThemeData,
        child: child,
      );
    }

    Widget _contentAnimation(
      AnimationController controller,
      DSOverlayFutureFunc cancelFunc,
      Widget child,
    ) {
      Widget _child = child;
      if (contentAnimation != null) {
        _child = contentAnimation(controller, cancelFunc, _child);
      }
      _child = Align(alignment: Alignment.bottomCenter, child: _child);
      return SafeArea(child: _child);
    }

    final cancel = DSOverlay.showAnimationWidget(
      builder: _builder,
      groupKey: _pickerKey,
      maskAnimation: maskAnimation,
      contentAnimation: _contentAnimation,
      maskColor: maskColor,
      backButtonBehavior: backButtonBehavior,
      duration: duration,
      animationDuration: animationDuration,
      animationReverseDuration: animationReverseDuration,
      enableKeyboardSafeArea: enableKeyboardSafeArea,
      crossPage: crossPage,
      clickClose: clickClose,
      allowClick: allowClick,
      ignoreContentClick: ignoreContentClick,
      onlyOne: onlyOne,
      onCloseStart: onCloseStart,
      onClose: onClose,
      onCloseEnd: onCloseEnd,
    );
    // _onCancel = (v, i) async {
    //   await cancel();
    //   if (onCancel != null) {
    //     onCancel(v, i);
    //   }
    // };
    // _onConfirm = (v, i) async {
    //   await cancel();
    //   if (onConfirm != null) {
    //     onConfirm(v, i);
    //   }
    // };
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
    this.actionSheetThemeData,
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
  final Function(DSActionSheetItem actionSheetItem, int index)? onSelect;

  /// 选项文本样式
  final TextStyle? textStyle;

  /// 标题文本样式
  final TextStyle? titleTextStyle;

  /// 取消按钮文本样式
  final TextStyle? cancelTextStyle;

  /// 按钮主题
  final DSButtonThemeData? buttonThemeData;

  /// 自定义主题
  final DSActionSheetThemeData? actionSheetThemeData;

  /// 自定义内容
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    if (actions == null && child == null) {
      return const SizedBox();
    }
    final _themeData = DSTheme.of(context);
    final _actionSheetThemeData = DSActionSheetTheme.of(context);
    final _buttonThemeData = DSButtonTheme.of(context)
        .copyWith(
          buttonMediumSizeHeight: _actionSheetThemeData.actionSheetItemHeight,
          buttonNormalTypeColor: _actionSheetThemeData.actionSheetItemColor,
          buttonNormalTypeBackgroundColor:
              _actionSheetThemeData.actionSheetItemBackgroundColor,
          buttonNormalTypeHighlightColor:
              _actionSheetThemeData.actionSheetItemHighlightColor,
        )
        .merge(buttonThemeData);
    final constraints = BoxConstraints(
      maxWidth: (fullWidth
              ? double.infinity
              : _actionSheetThemeData.actionSheetMaxWidth) ??
          double.infinity,
      maxHeight: MediaQuery.of(context).size.height *
          (_actionSheetThemeData.actionSheetMaxHeightRatio ?? 1),
    );
    // 内容是否溢出
    bool isOverflow = false;
    if (child == null) {
      double totalHeight =
          actions!.length * (_actionSheetThemeData.actionSheetItemHeight ?? 0) +
              (actions!.length - 1) *
                  (_actionSheetThemeData.actionSheetItemSplitHeight ?? 0);
      if (titleText != null) {
        totalHeight += _actionSheetThemeData.actionSheetTitleHeight ?? 0;
      }
      if (cancelText != null) {
        totalHeight += (_actionSheetThemeData.actionSheetItemHeight ?? 0) +
            (_actionSheetThemeData.actionSheetItemSplitHeight ?? 0);
      }
      isOverflow = totalHeight > constraints.maxHeight;
    }
    return DSButtonTheme(
      data: _buttonThemeData,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
              _actionSheetThemeData.actionSheetBorderRadius ?? 0),
          color: _actionSheetThemeData.actionSheetBackgroundColor,
        ),
        constraints: constraints,
        margin: _actionSheetThemeData.actionSheetMargin,
        clipBehavior: Clip.hardEdge,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            buildTitle(_themeData, _actionSheetThemeData),
            if (isOverflow)
              Expanded(
                child: ListView(
                  children: buildActions(_themeData, _actionSheetThemeData),
                ),
              )
            else
              ...buildActions(_themeData, _actionSheetThemeData),
            ...buildCancel(_themeData, _actionSheetThemeData)
          ],
        ),
      ),
    );
  }

  ///  标题
  Widget buildTitle(
      DSThemeData themeData, DSActionSheetThemeData actionSheetThemeData) {
    if (titleText == null) {
      return const SizedBox();
    }
    final _titleTextStyle = (themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
          color: actionSheetThemeData.actionSheetTitleColor,
          fontSize: actionSheetThemeData.actionSheetTitleFontSize,
        )
        .merge(textStyle);
    return Container(
      height: actionSheetThemeData.actionSheetTitleHeight,
      padding: actionSheetThemeData.actionSheetTitlePadding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[DSText(data: titleText, style: _titleTextStyle)],
      ),
    );
  }

  /// 选项
  List<Widget> buildActions(
      DSThemeData themeData, DSActionSheetThemeData actionSheetThemeData) {
    if (child != null) {
      return [child!];
    }
    final List<Widget> widgets = [];
    final _textStyle = (themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
          color: actionSheetThemeData.actionSheetItemColor,
          fontSize: actionSheetThemeData.actionSheetItemFontSize,
        )
        .merge(textStyle);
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
        widgets.add(buildSplit(actionSheetThemeData));
      }
    }
    return widgets;
  }

  /// 取消按钮
  List<Widget> buildCancel(
      DSThemeData themeData, DSActionSheetThemeData actionSheetThemeData) {
    if (cancelText == null) {
      return [];
    }
    final _cancelTextStyle = (themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
          color: actionSheetThemeData.actionSheetItemCancelColor,
          fontSize: actionSheetThemeData.actionSheetItemFontSize,
        )
        .merge(textStyle);
    return [
      buildSplit(actionSheetThemeData),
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
  Widget buildSplit(DSActionSheetThemeData actionSheetThemeData) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: (actionSheetThemeData.actionSheetMaxWidth ?? 0) -
            (actionSheetThemeData.actionSheetItemPadding?.horizontal ?? 0),
      ),
      height: actionSheetThemeData.actionSheetItemSplitHeight,
      color: actionSheetThemeData.actionSheetItemSplitColor,
    );
  }
}
