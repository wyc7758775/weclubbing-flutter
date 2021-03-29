import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/helpers/extend_theme.dart';
import 'package:weclubbing/design_widgets/radio/radio.dart';
import 'package:weclubbing/design_widgets/radio/radio_group.dart';
import 'package:weclubbing/design_widgets/radio/radio_group_theme.dart';
import 'package:weclubbing/design_widgets/view/view_styles.dart';

///Radio样式
class DSRadioGroupStyles extends ExtendTheme<DSRadioGroupTheme> {
  ///构造
  DSRadioGroupStyles(
      {this.theme, this.containerStyles, this.iconStyles, this.labelStyles});

  ///自定义样式
  DSRadioGroupTheme? theme;

  ///外层样式
  final DSViewStyles? containerStyles;

  ///Icon样式
  final DSViewStyles? iconStyles;

  ///文字样式
  final DSTextViewStyles? labelStyles;

  ///当前组件主题(Null safety)
  DSRadioGroupTheme get activeTheme => componentTheme!.merge(theme);

  ///外层样式
  DSViewStyles getContainerStyles(DSRadioGroupDirection direction, int colNum) {
    DSViewStylesFlexWrap wrap = DSViewStylesFlexWrap.nowrap;
    if (direction == DSRadioGroupDirection.horizontal) {
      wrap = DSViewStylesFlexWrap.wrap;
    }
    if (direction == DSRadioGroupDirection.horizontal && colNum > 1) {
      direction = DSRadioGroupDirection.vertical;
      wrap = DSViewStylesFlexWrap.nowrap;
    }
    return DSViewStyles(
      flexDirection: direction == DSRadioGroupDirection.horizontal
          ? DSViewStylesFlexDirection.row
          : DSViewStylesFlexDirection.column,
      flexWrap: wrap,
    ).merge(containerStyles);
  }

  ///选项样式
  DSViewStyles getOptionStyles() => DSViewStyles(
      display: DSViewStylesDisplay.flex,
      flexDirection: DSViewStylesFlexDirection.row,
      justifyContentSize: DSViewStylesJustifyContentSize.min,
      justifyContent: activeTheme.justify);

  ///icon样式
  DSViewStyles getIconStyles(DSRadioDirection direction) => DSViewStyles(
          marginLeft:
              direction == DSRadioDirection.left ? 0 : activeTheme.spacing,
          marginRight:
              direction == DSRadioDirection.right ? 0 : activeTheme.spacing)
      .merge(iconStyles);

  ///labelStyles
  DSTextViewStyles getLabelStyles(bool disable) => DSTextViewStyles(
          fontSize: labelStyles?.fontSize ?? activeTheme.labelSize,
          color: disable
              ? (labelStyles?.color ?? activeTheme.labelColor)
              : activeTheme.disableColor)
      .merge(labelStyles);
}
