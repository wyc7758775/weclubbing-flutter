import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/theme/theme_config.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/loading/circular.dart';
import 'package:weclubbing/design_widgets/loading/loading_types.dart';
import 'package:weclubbing/design_widgets/loading/spinner.dart';

/// 加载图标
class DSLoading extends GetView<ThemeController> {
  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value!.customTheme.themeConfig;

  /// 初始化
  const DSLoading({
    Key? key,
    this.type = DSLoadingType.circular,
    this.value,
    this.size,
    this.color,
    this.circularBackgroundColor,
    this.text,
    this.vertical = false,
    this.styles,
    this.textViewContainerStyles,
    this.textViewStyles,
    // this.loading,
  }) : super(key: key);

  /// 加载图标类型
  final DSLoadingType type;

  /// 进度(0-1)
  final double? value;

  /// 加载大小
  final double? size;

  /// 加载颜色
  final Color? color;

  /// circular 加载背景颜色
  final Color? circularBackgroundColor;

  /// 加载描述
  final String? text;

  /// 加载条排列方式
  final bool vertical;

  /// 外层样式
  final DSViewStyles? styles;

  /// 加载描述外层样式
  final DSViewStyles? textViewContainerStyles;

  /// 加载描述样式
  final DSTextViewStyles? textViewStyles;

  /// 自定义内容
  // final Widget loading;

  /// 加载外层样式
  DSViewStyles get _containerStyles {
    return DSViewStyles(
      flexDirection: DSViewStylesFlexDirection.row,
      justifyContentSize: DSViewStylesJustifyContentSize.min,
      justifyContent: DSViewStylesJustifyContent.center,
      alignItems: DSViewStylesAlignItems.center,
      height: size,
    ).merge(styles);
  }

  /// 加载文字外层样式
  DSViewStyles get _textViewContainerStyles {
    return DSViewStyles(
      flexDirection: DSViewStylesFlexDirection.row,
      justifyContentSize: DSViewStylesJustifyContentSize.min,
      justifyContent: DSViewStylesJustifyContent.center,
      alignItems: DSViewStylesAlignItems.center,
      marginLeft: themeConfig.base.spaceXs,
    ).merge(textViewContainerStyles);
  }

  /// 加载文字样式
  DSTextViewStyles get _textViewStyles {
    return DSTextViewStyles().merge(textViewStyles);
  }

  @override
  Widget build(BuildContext context) {
    return DSView(
      styles: _containerStyles,
      children: [
        if (type == DSLoadingType.circular)
          DSLoadingCircular(
            size: size!,
            valueColor: color,
            backgroundColor: circularBackgroundColor,
          )
        else
          DSLoadingSpinner(
            size: size! / 3,
            valueColor: color!,
          ),
        if (text != null)
          DSView(
            styles: _textViewContainerStyles,
            children: [
              DSTextView(
                text: text!,
                styles: _textViewStyles,
              ),
            ],
          ),
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(DiagnosticsProperty<DSLoadingType>('type', type));
    properties.add(DiagnosticsProperty<double>('value', value));
    properties.add(DiagnosticsProperty<double>('size', size));
    properties.add(DiagnosticsProperty<Color>('color', color));
    properties.add(DiagnosticsProperty<Color>(
        'circularBackgroundColor', circularBackgroundColor));
    properties.add(DiagnosticsProperty<String>('text', text));
    properties.add(DiagnosticsProperty<bool>('vertical', vertical));
    properties.add(DiagnosticsProperty<DSViewStyles>('styles', styles));
    properties.add(DiagnosticsProperty<DSTextViewStyles>(
        'textViewStyles', textViewStyles));
  }
}
