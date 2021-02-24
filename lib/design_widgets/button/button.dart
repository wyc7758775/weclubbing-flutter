import 'dart:math';

import 'package:flutter/material.dart';

import 'package:styled_widget/styled_widget.dart';

import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/helpers/enum_helper.dart';
import 'package:weclubbing/commons/theme/theme_config.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 按钮
class Button extends GetView<ThemeController> {
  /// 类型，可选值为 normal primary success warning danger
  final ButtonType type;

  /// 尺寸，可选值为 mini small normal large
  final ButtonSize size;

  /// 按钮文字
  final String text;

  /// 按钮文字样式
  final TextViewStyles textViewStyles;

  /// 按钮颜色
  final Color color;

  /// 按钮渐变颜色
  final Gradient gradientColor;

  /// 左侧图标
  final Widget icon;

  /// TODO 左侧图标链接
  // final String iconUrl;

  /// 是否为块级元素
  final bool block;

  /// 是否为朴素按钮
  final bool plain;

  /// 是否为方形按钮
  final bool square;

  /// 是否为圆形按钮
  final bool round;

  /// 是否为禁用按钮
  final bool disabled;

  /// 是否使用 0.5px 边框
  final bool hairline;

  /// 是否显示为加载状态
  final bool loading;

  /// 加载状态提示文字
  final String loadingText;

  /// TODO 加载状态图标类型，可选值为 spinner circular
  // loadingType

  /// 加载图标大小
  final double loadingSize;

  /// 点击透明度
  final double activeOpacity;

  /// 点击背景
  final Color underlayColor;

  /// 外层样式
  final ViewStyles styles;

  /// 内层样式
  final ViewStyles containerStyles;

  /// 点击后回调
  final VoidCallback onLongPress;

  /// 长按后回调
  final VoidCallback onPress;

  /// 初始化
  Button({
    Key key,
    this.type = ButtonType.normal,
    this.size = ButtonSize.normal,
    this.text,
    this.textViewStyles,
    this.color,
    this.gradientColor,
    this.icon,
    this.block = false,
    this.plain = false,
    this.square = false,
    this.round = false,
    this.disabled = false,
    this.hairline = false,
    this.loading = false,
    this.loadingText,
    this.loadingSize,
    this.activeOpacity = 0.4,
    this.underlayColor,
    this.styles,
    this.containerStyles,
    this.onPress,
    this.onLongPress,
  })  : assert(
          size is ButtonSize,
          "button_size_must_be_one_of_mini_small_normal_large".tr,
        ),
        assert(
          type is ButtonType,
          "button_type_must_be_one_of_default_primary_success_danger_warning"
              .tr,
        ),
        super(key: key);

  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value.customTheme.themeConfig;

  /// 背景颜色
  Color get backgroundColor {
    final Color backgroundColor =
        themeConfig.components.buttonNormalTypeBackgroundColor;
    if (plain) {
      return backgroundColor;
    }
    if (color != null && !plain) {
      return color;
    }
    final String key =
        'button${enumStringValue(type).capitalizeFirst}TypeBackgroundColor';
    return themeConfig.components.keyValue<Color>(key) ?? backgroundColor;
  }

  /// 边框颜色
  Color get borderColor {
    final Color borderColor =
        themeConfig.components.buttonNormalTypeBorderColor;
    if (color != null) {
      return color;
    }
    final String key =
        'button${enumStringValue(type).capitalizeFirst}TypeBorderColor';
    return themeConfig.components.keyValue<Color>(key) ?? borderColor;
  }

  /// 字体颜色
  Color get fontColor {
    final Color color = themeConfig.components.buttonNormalTypeColor;
    if (plain) {
      return borderColor;
    }
    final String key =
        'button${enumStringValue(type).capitalizeFirst}TypeColor';
    return themeConfig.components.keyValue<Color>(key) ?? color;
  }

  /// 内边距
  double get paddingHorizontal {
    double value = 0;
    switch (size) {
      case ButtonSize.mini:
        value = themeConfig.base.spaceXs1;
        break;
      case ButtonSize.small:
        value = themeConfig.base.spaceXs;
        break;
      case ButtonSize.normal:
        value = themeConfig.base.spaceSm;
        break;
      case ButtonSize.large:
        value = themeConfig.base.spaceLg;
        break;
    }
    return value;
  }

  /// 高度
  double get height {
    double height;
    final String key =
        'button${enumStringValue(size).capitalizeFirst}SizeHeight';
    return themeConfig.components.keyValue<double>(key) ?? height;
  }

  /// 字体大小
  double get fontSize {
    double fontSize = themeConfig.base.fontSizeMd;
    switch (size) {
      case ButtonSize.mini:
        fontSize = themeConfig.base.fontSizeXs;
        break;
      case ButtonSize.small:
        fontSize = themeConfig.base.fontSizeSm;
        break;
      case ButtonSize.normal:
        fontSize = themeConfig.base.fontSizeMd;
        break;
      case ButtonSize.large:
        fontSize = themeConfig.base.fontSizeLg;
        break;
    }
    return fontSize;
  }

  /// 边框
  double get borderWidth {
    if (gradientColor != null) {
      return 0;
    }
    return hairline
        ? themeConfig.base.borderWidthHairline
        : themeConfig.components.buttonBorderWidth;
  }

  /// 边框半径
  double get borderRadius {
    if (square) {
      return 0;
    }
    return round
        ? themeConfig.components.buttonRoundBorderRadius
        : themeConfig.components.buttonBorderRadius;
  }

  /// 加载图标大小
  double get loadingSquareSize {
    return max<double>(24, loadingSize ?? fontSize);
  }

  /// 外层样式
  ViewStyles get touchableStyles {
    final _opacity =
        disabled ? themeConfig.components.buttonDisabledOpacity : 1.0;
    final touchableStyles = ViewStyles(
      flexDirection: ViewStylesFlexDirection.row,
      justifyContentSize: ViewStylesJustifyContentSize.min,
      justifyContent: ViewStylesJustifyContent.center,
      alignItems: ViewStylesAlignItems.center,
      height: height,
      paddingHorizontal: paddingHorizontal,
      borderWidth: borderWidth,
      borderColor: borderColor,
      borderRadius: borderRadius,
      backgroundColor: backgroundColor,
      opacity: _opacity,
    );
    return touchableStyles.merge(styles);
  }

  /// 内层样式
  ViewStyles get touchableContainerStyles {
    final touchableContainerStyles = ViewStyles(
      flexDirection: ViewStylesFlexDirection.row,
      justifyContentSize: ViewStylesJustifyContentSize.min,
      justifyContent: ViewStylesJustifyContent.center,
      alignItems: ViewStylesAlignItems.center,
    );
    return touchableContainerStyles.merge(containerStyles);
  }

  /// 加载内容样式
  ViewStyles get loadingContentStyles {
    return ViewStyles(
      flexDirection: ViewStylesFlexDirection.row,
      justifyContentSize: ViewStylesJustifyContentSize.min,
      justifyContent: ViewStylesJustifyContent.center,
      alignItems: ViewStylesAlignItems.center,
    );
  }

  /// 加载外层样式
  ViewStyles get loadingContainerStyles {
    return ViewStyles(
      flexDirection: ViewStylesFlexDirection.row,
      justifyContentSize: ViewStylesJustifyContentSize.min,
      justifyContent: ViewStylesJustifyContent.center,
      alignItems: ViewStylesAlignItems.center,
      width: loadingSquareSize,
      height: loadingSquareSize,
    );
  }

  /// 加载文字外层样式
  ViewStyles get loadingTextContainerStyles {
    return ViewStyles(
      flexDirection: ViewStylesFlexDirection.row,
      justifyContentSize: ViewStylesJustifyContentSize.min,
      justifyContent: ViewStylesJustifyContent.center,
      alignItems: ViewStylesAlignItems.center,
      marginLeft: themeConfig.base.spaceSm,
    );
  }

  /// 文字样式
  TextViewStyles get loadingTextStyles {
    final loadingTextStyles = TextViewStyles(
      color: fontColor,
      fontSize: fontSize,
    );
    return loadingTextStyles.merge(textViewStyles);
  }

  /// 点击回调
  void handlePress() {
    if (!disabled && !loading && onPress != null && onPress is Function) {
      onPress();
    }
  }

  /// 长按回调
  void handleLongPress() {
    if (!disabled &&
        !loading &&
        onLongPress != null &&
        onLongPress is Function) {
      onLongPress();
    }
  }

  /// 加载中
  Widget buildLoading() {
    return View(
      styles: loadingContentStyles,
      children: [
        View(
          styles: loadingContainerStyles,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation(fontColor),
              backgroundColor: backgroundColor,
              strokeWidth: themeConfig.base.borderWidthBase,
            ).constrained(width: loadingSquareSize, height: loadingSquareSize),
          ],
        ),
        if (loadingText != null)
          View(
            styles: loadingTextContainerStyles,
            children: [
              TextView(text: loadingText, styles: loadingTextStyles),
            ],
          ),
      ],
    );
  }

  /// 渲染
  @override
  Widget build(BuildContext context) {
    // 是否可点击
    final clickable = !disabled && !loading;
    return Touchable(
      styles: touchableStyles,
      activeOpacity: activeOpacity,
      underlayColor: underlayColor ?? backgroundColor,
      onPress: clickable ? handlePress : null,
      onLongPress: clickable ? handleLongPress : null,
      child: View(
        styles: touchableContainerStyles,
        children: [
          if (loading) buildLoading(),
          if (!loading && text != null)
            TextView(text: text, styles: loadingTextStyles),
        ],
      ),
    );
  }
}
