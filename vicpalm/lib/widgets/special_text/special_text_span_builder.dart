import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:extended_text_library/extended_text_library.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// import 'at_text.dart';
// import 'dollar_text.dart';
import 'emoji_text.dart';
// import 'image_text.dart';

///
class CustomSpecialTextSpanBuilder extends SpecialTextSpanBuilder {
  /// 默认
  static final defaultCustomSpecialTextSpanBuilder =
      CustomSpecialTextSpanBuilder();

  ///
  CustomSpecialTextSpanBuilder({
    this.showAtBackground = true,
  });

  /// whether show background for @somebody
  final bool showAtBackground;

  TextStyle _textStyle = CustomTheme.title3;

  double _textHeight = 0;

  @override
  TextSpan build(
    String data, {
    TextStyle? textStyle,
    SpecialTextGestureTapCallback? onTap,
  }) {
    if (kIsWeb) {
      return TextSpan(text: data, style: textStyle);
    }
    return super.build(data, textStyle: textStyle, onTap: onTap);
  }

  @override
  SpecialText? createSpecialText(
    String flag, {
    TextStyle? textStyle,
    SpecialTextGestureTapCallback? onTap,
    required int index,
  }) {
    if (flag.isEmpty) {
      return null;
    }

    if (textStyle == null) {
      _textStyle = CustomTheme.title3;
      _textHeight = _getTextHeight(_textStyle);
    } else if (textStyle != _textStyle) {
      _textStyle = textStyle;
      _textHeight = _getTextHeight(_textStyle);
    }

    // index is end index of start flag, so text start index should be index-(flag.length-1)
    if (isStart(flag, EmojiText.flag)) {
      return EmojiText(
        textStyle: _textStyle,
        textHeight: _textHeight,
        start: index - (EmojiText.flag.length - 1),
      );
    }
    // else if (isStart(flag, ImageText.flag)) {
    //   return ImageText(textStyle: textStyle,
    //       start: index - (ImageText.flag.length - 1), onTap: onTap);
    // } else if (isStart(flag, AtText.flag)) {
    //   return AtText(
    //     textStyle: textStyle,
    //     onTap,
    //     start: index - (AtText.flag.length - 1),
    //     showAtBackground: showAtBackground,
    //   );
    // } else if (isStart(flag, DollarText.flag)) {
    //   return DollarText(textStyle: textStyle, onTap,
    //       start: index - (DollarText.flag.length - 1));
    // }
    return null;
  }

  double _getTextHeight(TextStyle style) {
    final textPainter = TextPainter(
        text: TextSpan(text: '阿1', style: style),
        maxLines: 1,
        textDirection: TextDirection.ltr)
      ..layout();
    return textPainter.size.height;
  }
}
