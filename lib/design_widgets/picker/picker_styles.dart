import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/helpers/extend_theme.dart';

/// 选择器样式
class DSPickerStyles extends ExtendTheme<DSPickerTheme> {
  /// 构造
  DSPickerStyles({
    this.theme,
    this.containerStyles,
  });

  /// 自定义主题
  DSPickerTheme? theme;

  /// 外层样式
  final DSViewStyles? containerStyles;

  /// 当前组件主题(Null safety)
  DSPickerTheme get activeTheme => componentTheme!.merge(theme);

  /// 外层样式
  DSViewStyles getContainerStyles() => DSViewStyles().merge(containerStyles);
}
