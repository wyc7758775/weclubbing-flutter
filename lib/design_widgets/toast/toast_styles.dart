import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/helpers/extend_theme.dart';
import 'package:weclubbing/design_widgets/text_view/text_view_styles.dart';
import 'package:weclubbing/design_widgets/toast/toast_theme.dart';

///toast样式
class DSToastStyles extends ExtendTheme<DSToastTheme> {
  ///构造
  DSToastStyles({
    this.theme,
    this.labelStyles,
    this.containerStyles,
  });

  ///主题
  DSToastTheme? theme;

  ///文字样式
  DSTextViewStyles? labelStyles;

  ///外部样式
  DSViewStyles? containerStyles;

  /// 当前组件主题(Null safety)
  DSToastTheme get activeTheme => componentTheme!.merge(theme);

  DSViewStyles getContainerStyles(bool showIcon) {
    return DSViewStyles(
            minHeight: showIcon ? activeTheme.minWidth : null,
            minWidth: showIcon ? activeTheme.minHeight : null,
            display: DSViewStylesDisplay.flex,
            justifyContent: DSViewStylesJustifyContent.center,
            backgroundColor: activeTheme.backgroundColor,
            borderRadius: activeTheme.borderRadius,
            marginHorizontal: 20,
            paddingVertical: 10,
            paddingHorizontal: 15,
            justifyContentSize: DSViewStylesJustifyContentSize.min,
            alignItems: DSViewStylesAlignItems.center)
        .merge(containerStyles);
  }

  DSTextViewStyles getLabelStyles() => DSTextViewStyles(
          wrap: DSTextViewWrap.wrap,
          fontSize: activeTheme.labelSize,
          color: activeTheme.labelColor)
      .merge(labelStyles);
}
