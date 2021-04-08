import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/helpers/extend_theme.dart';

/// 宫格样式
class DSGridItemStyles extends ExtendTheme<DSGridTheme> {
  /// 构造
  DSGridItemStyles({
    this.theme,
    this.containerStyles,
    this.touchableStyles,
    this.badgeContainerStyles,
    this.iconStyles,
    this.textStyles,
  });

  /// 自定义主题
  DSGridTheme? theme;

  /// 外层样式
  final DSViewStyles? containerStyles;

  /// 外层样式
  final DSViewStyles? touchableStyles;

  /// 外层样式
  final DSViewStyles? badgeContainerStyles;

  /// 图标外层样式
  final DSViewStyles? iconStyles;

  /// 文字样式
  final DSTextViewStyles? textStyles;

  /// 当前组件主题(Null safety)
  DSGridTheme get activeTheme => componentTheme!.merge(theme);

  /// 外层样式
  DSViewStyles getCommonStyles({
    bool center = true,
    DSGridItemDirection direction = DSGridItemDirection.vertical,
    bool touchable = false,
    bool hasBorder = false,
    double gutter = 0,
  }) =>
      DSViewStyles(
        paddingHorizontal:
            touchable ? activeTheme.gridItemContentPaddingHorizontal : null,
        paddingVertical:
            touchable ? activeTheme.gridItemContentPaddingVertical : null,
        backgroundColor: activeTheme.gridItemContentBackgroundColor,
        flexDirection: direction == DSGridItemDirection.vertical
            ? DSViewStylesFlexDirection.column
            : DSViewStylesFlexDirection.row,
        justifyContent: center
            ? DSViewStylesJustifyContent.center
            : DSViewStylesJustifyContent.flexStart,
        alignItems: center
            ? DSViewStylesAlignItems.center
            : DSViewStylesAlignItems.flexStart,
        borderWidth: touchable && hasBorder
            ? themeConfig.base.borderWidthHairline / (gutter > 0 ? 1 : 2)
            : null,
        borderColor:
            touchable && hasBorder ? themeConfig.base.borderColor : null,
      ).merge(containerStyles);

  /// 外层样式
  DSViewStyles getContainerStyles({
    bool center = true,
    DSGridItemDirection direction = DSGridItemDirection.vertical,
    bool touchable = false,
    bool hasBorder = false,
    double gutter = 0,
  }) =>
      getCommonStyles(
        center: center,
        direction: direction,
        touchable: touchable,
        hasBorder: hasBorder,
        gutter: gutter,
      )
          .copyWith(
            width: double.infinity,
            height: double.infinity,
            marginHorizontal: gutter / 2,
          )
          .merge(containerStyles);

  /// 外层样式
  DSViewStyles getTouchableStyles({
    bool center = true,
    DSGridItemDirection direction = DSGridItemDirection.vertical,
    double width = 0,
    double height = 0,
    bool hasBorder = false,
    double gutter = 0,
  }) =>
      getCommonStyles(
        center: center,
        direction: direction,
        touchable: true,
        hasBorder: hasBorder,
        gutter: gutter,
      )
          .copyWith(
            width: width,
            height: height,
          )
          .merge(touchableStyles);

  /// 徽标外层样式
  DSViewStyles getBadgeContainerStyles() => DSViewStyles(
        flexDirection: DSViewStylesFlexDirection.column,
      ).merge(badgeContainerStyles);

  /// 图标外层样式
  DSViewStyles getIconStyles({
    DSGridItemDirection direction = DSGridItemDirection.vertical,
  }) =>
      DSViewStyles(
        flexDirection: DSViewStylesFlexDirection.column,
        marginBottom: direction == DSGridItemDirection.vertical
            ? themeConfig.base.spaceXs
            : null,
        marginRight: direction == DSGridItemDirection.horizontal
            ? themeConfig.base.spaceXs
            : null,
      ).merge(iconStyles);

  /// 文字样式
  DSTextViewStyles getTextStyles() => DSTextViewStyles(
        color: activeTheme.gridItemTextColor,
        fontSize: activeTheme.gridItemTextFontSize,
      ).merge(textStyles);
}
