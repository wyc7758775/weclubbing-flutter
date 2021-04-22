import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/helpers/extend_theme.dart';

/// 倒计时样式
class DSCountDownStyles extends ExtendTheme<DSCountDownTheme> {
  /// 构造
  DSCountDownStyles({
    this.theme,
    this.textStyles,
  });

  /// 自定义主题
  DSCountDownTheme? theme;

  /// 文字样式
  final DSTextViewStyles? textStyles;

  /// 当前组件主题(Null safety)
  DSCountDownTheme get activeTheme => componentTheme!.merge(theme);

  /// 文字样式
  DSTextViewStyles getTextStyles() => DSTextViewStyles(
        color: activeTheme.countDownTextColor,
        fontSize: activeTheme.countDownFontSize,
        // lineHeight: _theme.countDownLineHeight,
      ).merge(textStyles);
}
