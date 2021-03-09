import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:styled_widget/styled_widget.dart';

import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/theme/theme_config.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 加载圆圈
class DSLoadingCircular extends GetView<ThemeController> {
  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value!.customTheme.themeConfig;

  /// 初始化
  const DSLoadingCircular({
    Key? key,
    this.value,
    this.size = 24,
    this.valueColor,
    this.backgroundColor,
    this.strokeWidth,
    this.styles,
  }) : super(key: key);

  /// 进度(0-1)
  final double? value;

  /// 大小
  final double size;

  /// 转动圆圈颜色
  final Color? valueColor;

  /// 圆圈背景颜色
  final Color? backgroundColor;

  /// 圆圈宽度
  final double? strokeWidth;

  /// 样式
  final DSViewStyles? styles;

  /// 加载外层样式
  DSViewStyles get _styles {
    return DSViewStyles(
      flexDirection: DSViewStylesFlexDirection.row,
      justifyContentSize: DSViewStylesJustifyContentSize.min,
      justifyContent: DSViewStylesJustifyContent.center,
      alignItems: DSViewStylesAlignItems.center,
      width: size,
      height: size,
    ).merge(styles);
  }

  /// 渲染
  @override
  Widget build(BuildContext context) {
    return DSView(
      styles: _styles,
      children: [
        CircularProgressIndicator(
          value: value,
          valueColor:
              AlwaysStoppedAnimation(valueColor ?? themeConfig.colors.primary),
          backgroundColor: backgroundColor ?? themeConfig.colors.white,
          strokeWidth: strokeWidth ?? themeConfig.base.borderWidthBase,
        ).constrained(width: size, height: size),
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(DiagnosticsProperty<double>('value', value));
    properties.add(DiagnosticsProperty<double>('size', size));
    properties.add(DiagnosticsProperty<Color>('valueColor', valueColor));
    properties
        .add(DiagnosticsProperty<Color>('backgroundColor', backgroundColor));
    properties.add(DiagnosticsProperty<double>('strokeWidth', strokeWidth));
    properties.add(DiagnosticsProperty<DSViewStyles>('styles', styles));
  }
}
