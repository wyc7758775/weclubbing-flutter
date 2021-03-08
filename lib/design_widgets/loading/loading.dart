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
class Loading extends GetView<ThemeController> {
  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value!.customTheme.themeConfig;

  /// 初始化
  const Loading({
    Key? key,
    this.type = LoadingType.circular,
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
  final LoadingType type;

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
  final ViewStyles? styles;

  /// 加载描述外层样式
  final ViewStyles? textViewContainerStyles;

  /// 加载描述样式
  final TextViewStyles? textViewStyles;

  /// 自定义内容
  // final Widget loading;

  /// 加载外层样式
  ViewStyles get _containerStyles {
    return ViewStyles(
      flexDirection: ViewStylesFlexDirection.row,
      justifyContentSize: ViewStylesJustifyContentSize.min,
      justifyContent: ViewStylesJustifyContent.center,
      alignItems: ViewStylesAlignItems.center,
      height: size,
    ).merge(styles);
  }

  /// 加载文字外层样式
  ViewStyles get _textViewContainerStyles {
    return ViewStyles(
      flexDirection: ViewStylesFlexDirection.row,
      justifyContentSize: ViewStylesJustifyContentSize.min,
      justifyContent: ViewStylesJustifyContent.center,
      alignItems: ViewStylesAlignItems.center,
      marginLeft: themeConfig.base.spaceXs,
    ).merge(textViewContainerStyles);
  }

  /// 加载文字样式
  TextViewStyles get _textViewStyles {
    return TextViewStyles().merge(textViewStyles);
  }

  @override
  Widget build(BuildContext context) {
    return View(
      styles: _containerStyles,
      children: [
        if (type == LoadingType.circular)
          LoadingCircular(
            size: size!,
            valueColor: color,
            backgroundColor: circularBackgroundColor,
          )
        else
          LoadingSpinner(
            size: size! / 3,
            valueColor: color!,
          ),
        if (text != null)
          View(
            styles: _textViewContainerStyles,
            children: [
              TextView(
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

    properties.add(DiagnosticsProperty<LoadingType>('type', type));
    properties.add(DiagnosticsProperty<double>('value', value));
    properties.add(DiagnosticsProperty<double>('size', size));
    properties.add(DiagnosticsProperty<Color>('color', color));
    properties.add(DiagnosticsProperty<Color>(
        'circularBackgroundColor', circularBackgroundColor));
    properties.add(DiagnosticsProperty<String>('text', text));
    properties.add(DiagnosticsProperty<bool>('vertical', vertical));
    properties.add(DiagnosticsProperty<ViewStyles>('styles', styles));
    properties.add(
        DiagnosticsProperty<TextViewStyles>('textViewStyles', textViewStyles));
  }
}
