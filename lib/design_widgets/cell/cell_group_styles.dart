import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/helpers/extend_theme.dart';

/// 单元格样式
class DSCellGroupStyles extends ExtendTheme<DSCellGroupTheme> {
  /// 构造
  DSCellGroupStyles({
    this.theme,
    this.containerStyles,
    this.titleContainerStyles,
    this.titleStyles,
  });

  /// 自定义主题
  DSCellGroupTheme? theme;

  /// 分组外层样式
  final DSViewStyles? containerStyles;

  /// 分组标题外层样式
  final DSViewStyles? titleContainerStyles;

  /// 分组标题样式
  final DSTextViewStyles? titleStyles;

  /// 当前组件主题(Null safety)
  DSCellGroupTheme get activeTheme => componentTheme!.merge(theme);

  /// 边框样式
  DSViewStyles getContainerBorderStyles() => DSViewStyles(
        borderColor: activeTheme.cellGroupBorderColor,
        borderTopWidth: themeConfig.base.borderWidthHairline,
        borderBottomWidth: themeConfig.base.borderWidthHairline,
      ).merge(containerStyles);

  /// 外层样式
  DSViewStyles getContainerStyles({bool border = true}) => DSViewStyles(
        backgroundColor: activeTheme.cellGroupBackgroundColor,
      )
          .merge(border ? getContainerBorderStyles() : null)
          .merge(containerStyles);

  /// 外层标题样式
  DSViewStyles getTitleContainerStyles() => DSViewStyles(
        paddingVertical: activeTheme.cellGroupTitleVerticalPadding,
        paddingHorizontal: activeTheme.cellGroupTitleHorizontalPadding,
      ).merge(titleContainerStyles);

  /// 标题样式
  DSTextViewStyles getTitleStyles() => DSTextViewStyles(
        color: activeTheme.cellGroupTitleColor,
        fontSize: activeTheme.cellGroupTitleFontSize,
        // lineHeight: _theme.cellGroupTitleLineHeight,
      ).merge(titleStyles);
}
