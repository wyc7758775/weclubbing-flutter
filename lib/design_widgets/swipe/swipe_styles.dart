
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/helpers/extend_theme.dart';

/// slider样式
class DSSwipeStyles extends ExtendTheme<DSSwipeTheme> {
  /// 构造
  DSSwipeStyles(
      {this.theme,
        this.containerStyles,
        this.indicatorStyles,});

  /// 自定义主题
  DSSwipeTheme? theme;

  /// 外层样式
  final DSViewStyles? containerStyles;

  /// 指示器样式
  final DSViewStyles? indicatorStyles;

  /// 当前组件主题(Null safety)
  DSSwipeTheme get activeTheme => componentTheme!.merge(theme);



  /// 外层样式
  DSViewStyles getContainerStyles() => DSViewStyles(
    flexDirection: DSViewStylesFlexDirection.column,
  ).merge(containerStyles);
}
