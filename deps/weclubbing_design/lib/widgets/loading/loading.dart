import 'dart:math';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../text/text.dart';

part 'activity_indicator.dart';

part 'circular.dart';

part 'loading_theme.dart';

part 'spinner.dart';

/// 加载图标类型
enum DSLoadingType {
  /// 菊花
  spinner,

  /// 圆圈
  circular,
}

/// 加载图标
class DSLoading extends StatelessWidget {
  /// 构造
  const DSLoading({
    Key? key,
    this.type = DSLoadingType.spinner,
    this.value,
    this.text,
    this.textWidget,
    this.vertical = false,
    this.padding,
    this.textStyle,
    this.mainAxisAlignment = MainAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.min,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.textDirection,
    this.verticalDirection = VerticalDirection.down,
    this.textBaseline,
  }) : super(key: key);

  /// 加载图标类型
  final DSLoadingType type;

  /// 进度(0-1)
  final double? value;

  /// 加载描述
  final String? text;

  /// 加载描述组件
  final Widget? textWidget;

  /// 加载条排列方式
  final bool vertical;

  /// 加载与文字间距
  final EdgeInsetsGeometry? padding;

  /// 文本样式
  final TextStyle? textStyle;

  /// 主轴对齐
  final MainAxisAlignment mainAxisAlignment;

  /// 主轴尺寸
  final MainAxisSize mainAxisSize;

  /// 次轴对齐
  final CrossAxisAlignment crossAxisAlignment;

  /// 主轴方向
  final TextDirection? textDirection;

  /// 纵轴方向
  final VerticalDirection verticalDirection;

  /// 基线
  final TextBaseline? textBaseline;

  @override
  Widget build(BuildContext context) {
    final themeData = DSTheme.of(context);
    final loadingThemeData = DSLoadingTheme.of(context);
    final loadingSize = loadingThemeData.loadingSize ?? 0;
    final loadingColor = loadingThemeData.loadingColor;
    final loadingCircularBackgroundColor =
        loadingThemeData.loadingCircularBackgroundColor;
    final _textStyle = (themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
            color: loadingThemeData.loadingTextColor,
            fontSize: loadingThemeData.loadingTextFontSize)
        .merge(textStyle);
    final children = [
      if (type == DSLoadingType.circular)
        DSLoadingCircular(
            size: loadingSize,
            valueColor: loadingColor,
            backgroundColor: loadingCircularBackgroundColor)
      else
        DSLoadingSpinner(size: loadingSize / 2, valueColor: loadingColor),
      if (textWidget != null)
        textWidget!
      else if (text != null)
        Padding(
          padding: padding ??
              EdgeInsets.only(left: loadingThemeData.loadingSpacer ?? 0),
          child: DSText(data: text, style: _textStyle),
        ),
    ];
    if (vertical) {
      return Column(
        mainAxisAlignment: mainAxisAlignment,
        mainAxisSize: mainAxisSize,
        crossAxisAlignment: crossAxisAlignment,
        textDirection: textDirection,
        verticalDirection: verticalDirection,
        textBaseline: textBaseline,
        children: children,
      );
    }
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      mainAxisSize: mainAxisSize,
      crossAxisAlignment: crossAxisAlignment,
      textDirection: textDirection,
      verticalDirection: verticalDirection,
      textBaseline: textBaseline,
      children: children,
    );
  }
}
