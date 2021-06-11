part of 'nav_bar.dart';

/// 搜索样式
class DSNavBarStyles extends ExtendTheme<DSNavBarTheme> {
  /// 构造
  const DSNavBarStyles({
    this.titleTextStyle,
    this.theme,
  });

  /// 标题样式
  final TextStyle? titleTextStyle;

  /// 自定义主题
  final DSNavBarTheme? theme;

  /// 当前组件主题(Null safety)
  DSNavBarTheme get activeTheme => componentTheme.merge(theme);

  /// 标题样式
  TextStyle getTitleTextStyle() => themeConfig.textStyles.title1
      .copyWith(
        fontSize: activeTheme.navBarTitleFontSize,
        color: activeTheme.navBarTitleTextColor,
      )
      .merge(
        titleTextStyle,
      );
}
