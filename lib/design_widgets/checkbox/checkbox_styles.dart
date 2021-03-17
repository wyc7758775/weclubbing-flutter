import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/helpers/extend_theme.dart';
import 'package:weclubbing/design_widgets/view/view_styles.dart';

import 'checkbox.dart';
import 'checkbox_theme.dart';

///Radio样式
class DSCheckboxStyles extends ExtendTheme<DSCheckboxTheme> {
  ///构造
  DSCheckboxStyles(
      {this.theme, this.containerStyles, this.iconStyles, this.labelStyles});

  ///自定义样式
  DSCheckboxTheme? theme;

  ///外层样式
  final DSViewStyles? containerStyles;

  ///Icon样式
  final DSViewStyles? iconStyles;

  ///文字样式
  final DSTextViewStyles? labelStyles;

  ///当前组件主题(Null safety)
  DSCheckboxTheme get activeTheme => componentTheme!.merge(theme);

  ///外层样式
  DSViewStyles getContainerStyles() => DSViewStyles(
        display: DSViewStylesDisplay.flex,
        flexWrap: DSViewStylesFlexWrap.wrap,
        flexDirection: DSViewStylesFlexDirection.row,
        justifyContent: DSViewStylesJustifyContent.flexStart,
        alignItems: DSViewStylesAlignItems.center,
      ).merge(containerStyles);

  ///icon样式
  DSViewStyles getIconStyles(DSCheckboxDirection direction) => DSViewStyles(
          marginLeft:
              direction == DSCheckboxDirection.left ? 0 : activeTheme.spacing,
          marginRight:
              direction == DSCheckboxDirection.right ? 0 : activeTheme.spacing)
      .merge(iconStyles);

  ///labelStyles
  DSTextViewStyles getLabelStyles(bool disable) => DSTextViewStyles(
          fontSize: labelStyles?.fontSize ?? activeTheme.labelSize,
          color: disable
              ? (labelStyles?.color ?? activeTheme.labelColor)
              : activeTheme.disableColor)
      .merge(labelStyles);
}
