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
    TextStyle? itemTextStyle,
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
          itemTextStyle: itemTextStyle,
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
    this.itemTextStyle,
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
  final TextStyle? itemTextStyle;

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
          buttonMediumSizeHeight: _actionSheetThemeData.itemHeight,
          buttonNormalTypeTextColor: _actionSheetThemeData.itemTextStyle!.color,
          buttonNormalTypeBackgroundColor:
              _actionSheetThemeData.itemBackgroundColor,
          buttonNormalTypeHighlightColor:
              _actionSheetThemeData.itemHighlightColor,
        )
        .merge(buttonThemeData);
    final constraints = BoxConstraints(
      maxWidth: fullWidth ? double.infinity : _actionSheetThemeData.maxWidth!,
      maxHeight: MediaQuery.of(context).size.height *
          _actionSheetThemeData.maxHeightRatio!,
    );
    // 内容是否溢出
    bool isOverflow = false;
    if (child == null) {
      double totalHeight = actions!.length * _actionSheetThemeData.itemHeight!;
      if (titleText != null) {
        totalHeight += _actionSheetThemeData.titleHeight!;
      }
      if (cancelText != null) {
        totalHeight += _actionSheetThemeData.itemHeight!;
      }
      isOverflow = totalHeight > constraints.maxHeight;
    }
    return Material(
      color: Colors.transparent,
      child: DSButtonTheme(
        data: _buttonThemeData,
        child: Container(
          decoration: BoxDecoration(
            borderRadius:
                BorderRadius.circular(_actionSheetThemeData.borderRadius!),
            color: _actionSheetThemeData.backgroundColor,
          ),
          constraints: constraints,
          margin: _actionSheetThemeData.margin,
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
      ),
    );
  }

  ///  标题
  Widget buildTitle(DSActionSheetThemeData actionSheetThemeData) {
    if (titleText == null) {
      return const SizedBox();
    }
    final _titleTextStyle =
        titleTextStyle ?? actionSheetThemeData.titleTextStyle!.adaptTextStyle;
    return Container(
      height: actionSheetThemeData.titleHeight,
      padding: actionSheetThemeData.titlePadding,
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
    final _itemTextStyle =
        itemTextStyle ?? actionSheetThemeData.itemTextStyle!.adaptTextStyle;
    final _length = actions!.length;
    for (int i = 0; i < _length; i++) {
      final DSActionSheetItem action = actions![i];
      widgets.add(
        DSButton(
          padding: actionSheetThemeData.itemPadding,
          round: false,
          text: action.name,
          textStyle: _itemTextStyle.copyWith(
            color: action.color ??
                (action.disabled
                    ? actionSheetThemeData.itemDisabledColor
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
    final _cancelTextStyle = cancelTextStyle ??
        actionSheetThemeData.itemTextStyle!
            .copyWith(color: actionSheetThemeData.itemCancelColor)
            .adaptTextStyle;
    return [
      buildBorder(actionSheetThemeData, padding: EdgeInsets.zero),
      DSButton(
        padding: actionSheetThemeData.itemPadding,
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
                  left: actionSheetThemeData.itemPadding!.left,
                  right: actionSheetThemeData.itemPadding!.right,
                ),
            color: actionSheetThemeData.itemBorderColor,
            height: actionSheetThemeData.itemBorderWidth,
          ),
        ),
      ],
    );
  }
}
