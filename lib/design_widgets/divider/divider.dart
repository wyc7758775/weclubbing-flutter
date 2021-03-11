import 'package:flutter/material.dart';

import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/theme/theme_config.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

///
class DSDivider extends GetView<ThemeController> {
  /// 初始化
  const DSDivider({
    Key? key,
    this.text,
    this.dashed = false,
    this.hairline = true,
    this.borderColor,
    this.textColor,
    this.contentLeftWidth = 20,
    this.contentRightWidth = 20,
    this.contentPosition = DSDividerContentTypes.center,
    this.containerStyles,
    this.contentStyles,
    this.contentTextStyles,
    this.contentLineStyles,
    this.contentLeftLineStyles,
    this.contentRightLineStyles,
  }) : super(key: key);

  /// 文字
  final String? text;

  /// TODO 是否使用虚线（等待原生支持）
  final bool dashed;

  /// 是否使用 0.5 线
  final bool hairline;

  /// 线颜色
  final Color? borderColor;

  /// 文字颜色
  final Color? textColor;

  /// 左线宽度
  final double? contentLeftWidth;

  /// 右线宽度
  final double? contentRightWidth;

  /// 内容位置，可选值为 left center right
  final DSDividerContentTypes contentPosition;

  /// 外层样式
  final DSViewStyles? containerStyles;

  /// 文字外层样式
  final DSViewStyles? contentStyles;

  /// 文字样式
  final DSTextViewStyles? contentTextStyles;

  /// 线样式
  final DSViewStyles? contentLineStyles;

  /// 左线样式
  final DSViewStyles? contentLeftLineStyles;

  /// 右线样式
  final DSViewStyles? contentRightLineStyles;

  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value!.customTheme.themeConfig;

  /// 分割线高度
  double get _lineHeight => hairline
      ? themeConfig.base.borderWidthHairline
      : themeConfig.base.borderWidthBase;

  /// 外层样式
  DSViewStyles get _containerStyles => DSViewStyles(
        justifyContent: DSViewStylesJustifyContent.center,
        alignItems: DSViewStylesAlignItems.center,
      ).merge(containerStyles);

  /// 文字外层样式
  DSViewStyles get _contentStyles => DSViewStyles(
        marginHorizontal: themeConfig.base.spaceMd,
        justifyContent: DSViewStylesJustifyContent.center,
        alignItems: DSViewStylesAlignItems.center,
      ).merge(contentStyles);

  /// 文字样式
  DSTextViewStyles get _contentTextStyles => DSTextViewStyles(
        textAlign: DSTextViewTextAlign.center,
      ).copyWith(color: textColor).merge(contentTextStyles);

  /// 线样式
  DSViewStyles get _contentLineStyles => DSViewStyles(
        height: _lineHeight,
        borderBottomWidth: _lineHeight,
        borderBottomColor: borderColor ?? themeConfig.base.borderColor,
        borderStyle: dashed
            ? DSViewStylesBorderStyle.dashed
            : DSViewStylesBorderStyle.solid,
      ).merge(contentLineStyles);

  /// 左线样式
  DSViewStyles get _contentLeftLineStyles => _contentLineStyles
      .copyWith(
        flex: 0,
        width: contentLeftWidth ?? 0,
      )
      .merge(contentLeftLineStyles);

  /// 右线样式
  DSViewStyles get _contentRightLineStyles => _contentLineStyles
      .copyWith(
        flex: 0,
        width: contentRightWidth ?? 0,
      )
      .merge(contentRightLineStyles);

  @override
  Widget build(BuildContext context) {
    return DSRow(
      styles: _containerStyles,
      children: [
        renderLine(
          lineStyles: contentPosition == DSDividerContentTypes.left
              ? _contentLeftLineStyles
              : null,
        ),
        renderContent(),
        renderLine(
          lineStyles: contentPosition == DSDividerContentTypes.right
              ? _contentRightLineStyles
              : null,
        ),
      ],
    );
  }

  /// 分割线
  Widget renderLine({DSViewStyles? lineStyles}) {
    return DSCol(
      styles: _contentLineStyles.merge(lineStyles),
      children: [DSView()],
    );
  }

  /// 内容
  Widget renderContent() {
    if (text == null) {
      return DSView();
    }
    return DSView(
      styles: _contentStyles,
      children: [
        DSTextView(
          styles: _contentTextStyles,
          text: text,
        )
      ],
    );
  }
}
