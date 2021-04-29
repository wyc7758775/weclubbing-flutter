import 'package:flutter/material.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/helpers/extend_theme.dart';

/// slider样式
class DSFieldStyles extends ExtendTheme<DSFieldTheme> {
  /// 构造
  DSFieldStyles({
    this.theme,
    this.containerStyles,
    this.labelContainerStyles,
    this.labelStyles,
    this.inputContainerStyles,
    this.inputStyles,
    this.placeholderStyles,
  });

  /// 自定义主题
  DSFieldTheme? theme;

  /// 外层样式
  final DSViewStyles? containerStyles;

  /// 文本外层样式
  final DSViewStyles? labelContainerStyles;

  /// 文本样式
  final DSTextViewStyles? labelStyles;

  /// 输入框外层样式
  final DSViewStyles? inputContainerStyles;

  /// 输入框文字样式
  final DSTextViewStyles? inputStyles;

  /// 输入框提示文字样式
  final DSTextViewStyles? placeholderStyles;

  /// 当前组件主题(Null safety)
  DSFieldTheme get activeTheme => componentTheme!.merge(theme);

  /// 外层样式
  DSViewStyles getContainerStyles() => DSViewStyles(
    borderWidth: 1,
    borderColor: Colors.grey[100],
    paddingHorizontal: 20,
    alignItems: DSViewStylesAlignItems.center,
    height: 50,
  ).merge(containerStyles);

  /// label 外层样式
  DSViewStyles getLabelContainerStyles(){
    return DSViewStyles(
      width: labelContainerStyles?.width ?? activeTheme.labelWidth,
    ).merge(labelContainerStyles);
  }

  /// label 文字样式
  DSTextViewStyles getLabelStyles(){
    return DSTextViewStyles(
      color: labelStyles?.color ?? activeTheme.labelColor,
      fontSize: labelStyles?.fontSize ?? activeTheme.labelSize,
    ).merge(labelStyles);
  }

  /// 输入框外层样式
  DSViewStyles getInputContainerStyles(){
    return DSViewStyles(
      flex: 1,
      alignItems: DSViewStylesAlignItems.center,
    ).merge(inputContainerStyles);
  }

  /// 输入框文字样式
  DSTextViewStyles getInputStyles(){
    return DSTextViewStyles(
      color: inputStyles?.color ?? activeTheme.textColor,
      fontSize: inputStyles?.fontSize ?? activeTheme.textSize,
    ).merge(inputStyles);
  }

  /// 提示文字样式
  DSTextViewStyles getPlaceholderStyles(){
    return DSTextViewStyles(
      color: placeholderStyles?.color ?? activeTheme.placeholderColor,
      fontSize: placeholderStyles?.fontSize ?? activeTheme.placeholderSize,
    ).merge(placeholderStyles);
  }

}
