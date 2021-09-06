import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../text/text.dart';

import 'activity_indicator.dart';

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
    this.size,
    this.color,
    this.circularBackgroundColor,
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

  /// 尺寸
  final double? size;

  /// 加载描述
  final String? text;

  /// 颜色
  final Color? color;

  /// 转圈圈背景颜色
  final Color? circularBackgroundColor;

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
    final _loadingThemeData = DSLoadingTheme.of(context);
    final loadingSize = size ?? _loadingThemeData.loadingSize ?? 10;
    final loadingColor = color ?? _loadingThemeData.loadingColor;
    final loadingCircularBackgroundColor = circularBackgroundColor ??
        _loadingThemeData.loadingCircularBackgroundColor;
    final _textStyle = (themeData.textThemeData.body ?? const TextStyle())
        .copyWith(
            color: _loadingThemeData.loadingTextColor,
            fontSize: _loadingThemeData.loadingTextFontSize)
        .merge(textStyle);
    final List<Widget> children = [];
    if (type == DSLoadingType.circular) {
      children.add(
        DSLoadingCircular(
          value: value,
          size: loadingSize,
          valueColor: loadingColor,
          backgroundColor: loadingCircularBackgroundColor,
        ),
      );
    } else {
      children.add(
        DSLoadingSpinner(
          value: value,
          size: loadingSize / 2,
          valueColor: loadingColor,
        ),
      );
    }
    if (textWidget != null) {
      children.add(textWidget!);
    } else if (text != null) {
      children.add(
        Padding(
          padding: padding ??
              EdgeInsets.only(left: _loadingThemeData.loadingSpacer ?? 0),
          child: DSText(data: text, style: _textStyle),
        ),
      );
    }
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
