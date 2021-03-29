import 'package:weclubbing/design_widgets/helpers/extend_theme.dart';
import 'package:weclubbing/design_widgets/pop_over/pop_over_theme.dart';

///气泡样式
class DSPopOverStyles extends ExtendTheme<DSPopOverTheme> {
  ///构造
  DSPopOverStyles({
    this.theme,
  });

  ///自定义主题
  DSPopOverTheme? theme;

  /// 当前组件主题(Null safety)
  DSPopOverTheme get activeTheme => componentTheme!.merge(theme);
}
