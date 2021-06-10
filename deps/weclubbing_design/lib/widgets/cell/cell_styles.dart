//
// import '../helpers/extend_theme.dart';
//
// /// 单元格样式
// class DSCellStyles extends ExtendTheme<DSCellTheme> {
//   /// 构造
//   DSCellStyles({
//     this.theme,
//     this.containerStyles,
//     this.contentContainerStyles,
//     this.leftIconContainerStyles,
//     this.rightIconContainerStyles,
//     this.titleContainerStyles,
//     this.titleStyles,
//     this.valueContainerStyles,
//     this.valueStyles,
//     this.labelContainerStyles,
//     this.labelStyles,
//   });
//
//   /// 自定义主题
//   DSCellTheme? theme;
//
//   /// 外层样式
//   final DSViewStyles? containerStyles;
//
//   /// 内容外层样式
//   final DSViewStyles? contentContainerStyles;
//
//   /// 左侧图标外层样式
//   final DSViewStyles? leftIconContainerStyles;
//
//   /// 右侧图标外层样式
//   final DSViewStyles? rightIconContainerStyles;
//
//   /// 标题外层样式
//   final DSViewStyles? titleContainerStyles;
//
//   /// 标题样式
//   final DSTextViewStyles? titleStyles;
//
//   /// 右侧内容外层样式
//   final DSViewStyles? valueContainerStyles;
//
//   /// 右侧内容样式
//   final DSTextViewStyles? valueStyles;
//
//   /// 描述外层样式
//   final DSViewStyles? labelContainerStyles;
//
//   /// 右侧样式
//   final DSTextViewStyles? labelStyles;
//
//   /// 当前组件主题(Null safety)
//   DSCellTheme get activeTheme => componentTheme!.merge(theme);
//
//   /// 外层样式
//   DSViewStyles getContainerStyles() => DSViewStyles(
//         flexDirection: DSViewStylesFlexDirection.column,
//         paddingHorizontal: activeTheme.cellHorizontalPadding,
//         backgroundColor: activeTheme.cellBackgroundColor,
//       ).merge(containerStyles);
//
//   /// 内容外层样式
//   DSViewStyles getContentContainerStyles(CellSize size) => DSViewStyles(
//         paddingVertical: size == CellSize.normal
//             ? activeTheme.cellVerticalPadding
//             : activeTheme.cellLargeVerticalPadding,
//         alignItems: DSViewStylesAlignItems.center,
//       ).merge(contentContainerStyles);
//
//   /// 左侧图标外层样式
//   DSViewStyles getLeftIconContainerStyles() => DSViewStyles(
//         marginRight: themeConfig.base.spaceXs,
//       ).merge(leftIconContainerStyles);
//
//   /// 右侧图标外层样式
//   DSViewStyles getRightIconContainerStyles() => DSViewStyles(
//         marginLeft: themeConfig.base.spaceXs,
//       ).merge(rightIconContainerStyles);
//
//   /// 标题外层样式
//   DSViewStyles getTitleContainerStyles() =>
//       DSViewStyles().merge(titleContainerStyles);
//
//   /// 标题样式
//   DSTextViewStyles getTitleStyles(CellSize size) => DSTextViewStyles(
//         color: activeTheme.cellTextColor,
//         fontSize: size == CellSize.normal
//             ? activeTheme.cellFontSize
//             : activeTheme.cellLargeTitleFontSize,
//         // lineHeight: _theme.cellLineHeight,
//       ).merge(titleStyles);
//
//   /// 右侧内容外层样式
//   DSViewStyles getValueContainerStyles({bool hasTitle = false}) => DSViewStyles(
//         justifyContent: DSViewStylesJustifyContent.center,
//         alignItems: hasTitle
//             ? DSViewStylesAlignItems.flexEnd
//             : DSViewStylesAlignItems.flexStart,
//       ).merge(valueContainerStyles);
//
//   /// 右侧内容样式
//   DSTextViewStyles getValueStyles(CellSize size) => getTitleStyles(size)
//       .copyWith(
//         color: activeTheme.cellValueColor,
//       )
//       .merge(valueStyles);
//
//   /// 描述外层样式
//   DSViewStyles getLabelContainerStyles({bool center = false}) => DSViewStyles(
//         marginTop: !center ? 0 : activeTheme.cellLabelMarginBottom,
//         marginBottom: center ? 0 : activeTheme.cellLabelMarginBottom,
//       ).merge(labelContainerStyles);
//
//   /// 右侧样式
//   DSTextViewStyles getLabelStyles(CellSize size) => DSTextViewStyles(
//         color: activeTheme.cellLabelColor,
//         fontSize: size == CellSize.normal
//             ? activeTheme.cellLabelFontSize
//             : activeTheme.cellLargeLabelFontSize,
//         // lineHeight: _theme.cellLabelLineHeight,
//       ).merge(labelStyles);
// }
