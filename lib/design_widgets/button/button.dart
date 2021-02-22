import 'package:flutter/material.dart';
import 'package:styled_widget/styled_widget.dart';

import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/helpers/enum_helper.dart';
import 'package:weclubbing/commons/theme/theme_config.dart';

/// 按钮类型
enum ButtonType {
  /// 默认按钮
  normal,

  /// 主要按钮
  primary,

  /// 信息按钮
  success,

  /// 危险按钮
  danger,

  ///警告按钮
  warning,
}

/// 按钮尺寸
enum ButtonSize {
  /// 超小尺寸
  mini,

  /// 小尺寸
  small,

  /// 正常尺寸
  normal,

  /// 大尺寸
  large,
}

/// 按钮
class Button extends GetView<ThemeController> {
  /// 类型，可选值为 normal primary success warning danger
  final ButtonType type;

  /// 尺寸，可选值为 mini small normal large
  final ButtonSize size;

  /// 按钮文字
  final String text;

  /// 按钮文字样式
  final TextStyle textStyle;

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

  /// 内边距
  final EdgeInsets padding;

  /// 边框半径
  final BorderRadius borderRadius;

  /// 点击后回调
  final Function() onClick;

  /// 初始化
  Button({
    Key key,
    this.type = ButtonType.normal,
    this.size = ButtonSize.normal,
    this.text,
    this.textStyle,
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
    this.padding,
    this.borderRadius,
    this.onClick,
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
  Color getBackgroundColorByType() {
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
  Color getBorderColorByType() {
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
  Color getFontColorByType() {
    final Color color = themeConfig.components.buttonNormalTypeColor;
    if (plain) {
      return getBorderColorByType();
    }
    final String key =
        'button${enumStringValue(type).capitalizeFirst}TypeColor';
    return themeConfig.components.keyValue<Color>(key) ?? color;
  }

  /// 内边距
  EdgeInsets getPaddingBySize() {
    if (padding != null) {
      return padding;
    }
    double paddingHorizontal;
    switch (size) {
      case ButtonSize.mini:
        paddingHorizontal = themeConfig.base.spaceXs1;
        break;
      case ButtonSize.small:
        paddingHorizontal = themeConfig.base.spaceXs;
        break;
      case ButtonSize.normal:
        paddingHorizontal = themeConfig.base.spaceSm;
        break;
      case ButtonSize.large:
        paddingHorizontal = themeConfig.base.spaceLg;
        break;
    }
    return EdgeInsets.symmetric(horizontal: paddingHorizontal);
  }

  /// 高度
  double getHeightBySize() {
    double height;
    final String key =
        'button${enumStringValue(size).capitalizeFirst}SizeHeight';
    return themeConfig.components.keyValue<double>(key) ?? height;
  }

  /// 字体大小
  double getFontSizeBySize() {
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
  Border getBorder() {
    if (gradientColor != null) {
      return null;
    }
    return Border.all(
      color: getBorderColorByType(),
      width: hairline
          ? themeConfig.base.borderWidthHairline
          : themeConfig.components.buttonBorderWidth,
    );
  }

  /// 边框半径
  BorderRadius getBorderRadius() {
    if (borderRadius != null) {
      return borderRadius;
    }
    if (square) {
      return null;
    }
    return BorderRadius.circular(
      round
          ? themeConfig.components.buttonRoundBorderRadius
          : themeConfig.components.buttonBorderRadius,
    );
  }

  /// 文字样式
  TextStyle getTextStyle() {
    return textStyle ??
        TextStyle(color: getFontColorByType(), fontSize: getFontSizeBySize());
  }

  /// 点击回调
  void handleClick() {
    if (!disabled && !loading && onClick != null && onClick is Function) {
      onClick();
    }
  }

  /// 加载中
  Widget buildLoading() {
    final size = loadingSize ?? getFontSizeBySize();
    return <Widget>[
      SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation(getFontColorByType()),
          backgroundColor: getBackgroundColorByType(),
          strokeWidth: themeConfig.base.borderWidthBase,
        ),
      ),
      if (loadingText != null)
        Container(
          margin: EdgeInsets.only(left: themeConfig.base.spaceSm),
          child: Text(loadingText, style: getTextStyle()),
        ),
    ].toRow();
  }

  /// 内容
  Widget buildContent() {
    return Container(
      height: getHeightBySize(),
      padding: getPaddingBySize(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: block ? MainAxisSize.max : MainAxisSize.min,
        children: <Widget>[
          if (loading) buildLoading(),
          if (!loading && text != null) Text(text, style: getTextStyle()),
        ],
      ),
    );
  }

  /// 渲染
  @override
  Widget build(BuildContext context) {
    // 透明度
    final _opacity =
        disabled ? themeConfig.components.buttonDisabledOpacity : 1.0;
    // 是否可点击
    final clickable = !disabled && !loading;
    // 边框半径
    final _borderRadius = getBorderRadius();
    // 点击选中颜色
    final focusColor = !clickable
        ? themeConfig.colors.transparent
        : Theme.of(context).focusColor;
    // 点击高亮颜色
    final highlightColor = !clickable
        ? themeConfig.colors.transparent
        : Theme.of(context).highlightColor;
    // 点击悬停颜色
    final hoverColor = !clickable
        ? themeConfig.colors.transparent
        : Theme.of(context).hoverColor;
    // 点击溅射颜色
    final splashColor = !clickable
        ? themeConfig.colors.transparent
        : Theme.of(context).splashColor;
    return Opacity(
      opacity: _opacity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: getBackgroundColorByType(),
          gradient: gradientColor,
          border: getBorder(),
          borderRadius: _borderRadius,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            focusColor: focusColor,
            highlightColor: highlightColor,
            hoverColor: hoverColor,
            splashColor: splashColor,
            borderRadius: _borderRadius,
            onTap: handleClick,
            child: buildContent(),
          ),
        ),
      ),
    );
  }
}
